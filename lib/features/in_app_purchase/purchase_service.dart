/// In-app purchase service using RevenueCat
library;

import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:flutter/foundation.dart';

/// Purchase result
class PurchaseResult {
  final bool success;
  final String? error;
  final CustomerInfo? customerInfo;
  final String? productId;
  
  const PurchaseResult({
    required this.success,
    this.error,
    this.customerInfo,
    this.productId,
  });
}

/// In-app purchase service interface
abstract class PurchaseService {
  Future<void> initialize(String apiKey);
  Future<PurchaseResult> purchaseProduct(String productId);
  Future<PurchaseResult> restorePurchases();
  Future<List<StoreProduct>> getProducts(List<String> productIds);
  Future<CustomerInfo?> getCustomerInfo();
  Future<bool> isPremium();
}

/// RevenueCat implementation
class RevenueCatPurchaseService implements PurchaseService {
  bool _isInitialized = false;
  
  @override
  Future<void> initialize(String apiKey) async {
    try {
      await Purchases.setLogLevel(LogLevel.debug);
      await Purchases.configure(PurchasesConfiguration(apiKey));
      _isInitialized = true;
      
      if (kDebugMode) {
        print('RevenueCat initialized successfully');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Failed to initialize RevenueCat: $e');
      }
      rethrow;
    }
  }
  
  @override
  Future<PurchaseResult> purchaseProduct(String productId) async {
    if (!_isInitialized) {
      return const PurchaseResult(
        success: false,
        error: 'Purchase service not initialized',
      );
    }
    
    try {
      final customerInfo = await Purchases.purchaseStoreProduct(
        await _getStoreProduct(productId),
      );
      
      return PurchaseResult(
        success: true,
        customerInfo: customerInfo,
        productId: productId,
      );
    } catch (e) {
      return PurchaseResult(
        success: false,
        error: 'Purchase failed: $e',
      );
    }
  }
  
  @override
  Future<PurchaseResult> restorePurchases() async {
    if (!_isInitialized) {
      return const PurchaseResult(
        success: false,
        error: 'Purchase service not initialized',
      );
    }
    
    try {
      final customerInfo = await Purchases.restorePurchases();
      
      return PurchaseResult(
        success: true,
        customerInfo: customerInfo,
      );
    } catch (e) {
      return PurchaseResult(
        success: false,
        error: 'Restore failed: $e',
      );
    }
  }
  
  @override
  Future<List<StoreProduct>> getProducts(List<String> productIds) async {
    if (!_isInitialized) {
      return [];
    }
    
    try {
      final products = await Purchases.getProducts(productIds);
      return products;
    } catch (e) {
      if (kDebugMode) {
        print('Failed to get products: $e');
      }
      return [];
    }
  }
  
  @override
  Future<CustomerInfo?> getCustomerInfo() async {
    if (!_isInitialized) {
      return null;
    }
    
    try {
      return await Purchases.getCustomerInfo();
    } catch (e) {
      if (kDebugMode) {
        print('Failed to get customer info: $e');
      }
      return null;
    }
  }
  
  @override
  Future<bool> isPremium() async {
    final customerInfo = await getCustomerInfo();
    if (customerInfo == null) return false;
    
    return customerInfo.entitlements.active.isNotEmpty;
  }
 
  Future<StoreProduct> _getStoreProduct(String productId) async {
    final products = await getProducts([productId]);
    if (products.isEmpty) {
      throw Exception('Product not found: $productId');
    }
    return products.first;
  }
}
