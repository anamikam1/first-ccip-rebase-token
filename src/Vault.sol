//SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import {IRebaseToken} from "./interfaces/IRebaseToken.sol";

contract Vault {
    IRebaseToken public immutable i_rebaseToken;
    event Deposit(address indexed user, uint256 amount);
    event Redeem(address indexed user, uint256 amount);
    error Vault__RedeemFailed();

    constructor(IRebaseToken _rebaseToken) {
        i_rebaseToken = _rebaseToken;
    }

    receive() external payable {}

    /**
     * @notice This function allows users to deposit underlying assets (e.g., ETH) into the vault and receive rebase tokens in return.
     * @dev The mint function of the rebase token is called to mint new tokens for the
     */
    function deposit() external payable {
        // logic to handle deposits and minting of rebase tokens
        uint256 userInterestRate = i_rebaseToken.getInterestRate();
        i_rebaseToken.mint(msg.sender, msg.value, userInterestRate);
        emit Deposit(msg.sender, msg.value);
    }

    function getRebaseToken() external view returns (address) {
        return address(i_rebaseToken);
    }

    function redeem(uint256 _amount) external {
        // logic to handle redemption of rebase tokens and transfer of underlying assets
        if (_amount == type(uint256).max) {
            _amount = i_rebaseToken.balanceOf(msg.sender);
        }
        i_rebaseToken.burn(msg.sender, _amount);
        (bool success,) = payable(msg.sender).call{value: _amount}("");
        if (!success) {
            revert Vault__RedeemFailed();
        }
        emit Redeem(msg.sender, _amount);
    }
}

