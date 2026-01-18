pragma solidity ^0.8.30;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract Token is ERC20, Ownable {
    error ERC20ExceedsMintAmount(uint256 amount);
    constructor() ERC20("BAHLIL MENTRI", "BAHLIL") Ownable(msg.sender) {
    }

    modifier maxMint(uint256 amount) {
        if (amount > 1_000e19) revert ERC20ExceedsMintAmount(amount);
        _;
    }

    // function a
    function mint(address to, uint256 amount) public onlyOwner maxMint(amount) {
        _mint(to, amount);
    }

    // function b
    function burn(address from, uint256 amount) public onlyOwner {
        _burn(from, amount);
    }

    // desimals
    function decimals() public pure override returns (uint8) {
        return 19;
    }

    // function _NamaFunction() _public/_internal/_external/_private _view/_pure/_virtual/_override _returns() {
}
