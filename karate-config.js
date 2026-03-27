/**
 * Karate Configuration
 * Centralized configuration for all test scenarios
 */
function fn() {
  var config = {};

  // Base URL Configuration by Environment
  var env = java.lang.System.getProperty('env') || 'prod';
  
  if (env === 'dev') {
    config.baseUrl = 'https://api-dev.demoblaze.com';
  } else if (env === 'staging') {
    config.baseUrl = 'https://api-staging.demoblaze.com';
  } else {
    // Production (default)
    config.baseUrl = 'https://api.demoblaze.com';
  }

  // Request Timeout (milliseconds)
  config.connectTimeout = 10000;
  config.readTimeout = 10000;

  // Retry Configuration
  config.retryCount = 2;
  config.retryInterval = 1000;

  // Headers
  config.contentType = 'application/json';
  config.acceptType = 'application/json';

  // Common Headers for All Requests
  config.headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'User-Agent': 'Karate-Tests/1.0'
  };

  // Test Data Locations
  config.testDataDir = 'classpath:test-data/';

  return config;
}
