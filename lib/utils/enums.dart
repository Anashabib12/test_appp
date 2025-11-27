enum Endpoint {
  // AUTH
  login('/login'),
  refreshToken('/refresh'),
  logout('/logout'),
  changePassword('/change-password'),
  updatePassword('/forgot-password'),
  resetPassword('/otp-verification'),
  resetPasswordWithNewPassword('/reset-password'),
  updateProfile('/profile'),
  getTips('/tips'),
  getServices('/services'),
  termsAndConditions('/content/terms-and-conditions'),
  privacyPolicy('/content/privacy-policy'),
  aboutUs('/content/about'),
  helpAndSupport('/content/help-and-support'),
  financialUploadReceipt('/financial/upload'),
  getMe('/me');

  final String path;

  const Endpoint(this.path);
}

enum BaseUrl {
  devUrl('https://overprone-dilettanteish-tobi.ngrok-free.dev/api/v1'),
  // prodUrl('https://wajba-backend-dd-ebf61820728d.herokuapp.com/api/v1');
  prodUrl('https://wajba-backend.devcustomprojects.com/api/v1');

  final String url;

  const BaseUrl(this.url);
}

enum S3Bucket {
  stagBucket('https://wajba-bucket.s3.us-east-2.amazonaws.com/'),
  liveBucket('https://wajba-production-bucket.s3.eu-north-1.amazonaws.com/');

  final String url;

  const S3Bucket(this.url);
}

enum RequestType {
  get,
  post,
  put,
  patch,
  delete,
  multipartPost,
  multipartPatch,
}