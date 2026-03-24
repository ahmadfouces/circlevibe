import '../../models/brand_model.dart';
import '../../models/brand_request_model.dart';

abstract class BrandRepositoryInterface {
  Future<List<BrandModel>> getAllBrands();
  Future<BrandModel?> getBrandById(String id);
  Future<List<BrandModel>> getFeaturedBrands();
  Future<void> followBrand(String userId, String brandId);
  Future<void> unfollowBrand(String userId, String brandId);
  Future<void> submitBrandRequest(BrandRequestModel request);
}
