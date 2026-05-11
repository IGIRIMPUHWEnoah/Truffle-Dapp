const index = artifacts.require("index");

module.exports = function (deployer) {
  deployer.deploy(index);
};