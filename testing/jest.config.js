const config = require("../jest.config");
module.exports = {
  ...config,
  rootDir: "..",
  testMatch: ["<rootDir>/testing/**/*.test.js"],
  testPathIgnorePatterns: require("@salesforce/sfdx-lwc-jest/config").jestConfig
    .testPathIgnorePatterns,
};
