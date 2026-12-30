
 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

import { OFT } from "@layerzerolabs/oft-evm/contracts/OFT.sol";
import { Ownable } from "@openzeppelin/contracts/access/Ownable.sol";

contract USDXOFT is OFT {

    uint256 public constant INITIAL_SUPPLY = 1_000_000 * 10**18;

    constructor(
        address endpoint,
        address delegate
    )
        OFT("USDX", "USDX", endpoint, delegate)
        Ownable(delegate)
    {
        _mint(delegate, INITIAL_SUPPLY);
    }

    // Only the owner can mint new tokens
    function mint(
        address to,
        uint256 amount
    ) external onlyOwner {
        require(to != address(0), "Invalid recipient");
        require(amount > 0, "Amount must be greater than zero");

        _mint(to, amount * 10**18);
    }
}
