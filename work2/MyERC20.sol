// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * 参考 openzeppelin-contracts/contracts/token/ERC20/IERC20.sol实现一个简单的 ERC20 代币合约。要求：
 * 合约包含以下标准 ERC20 功能：
 * balanceOf：查询账户余额。
 * transfer：转账。
 * approve 和 transferFrom：授权和代扣转账。
 * 使用 event 记录转账和授权操作。
 * 提供 mint 函数，允许合约所有者增发代币。
 * 提示：
 * 使用 mapping 存储账户余额和授权信息。
 * 使用 event 定义 Transfer 和 Approval 事件。
 * 部署到sepolia 测试网，导入到自己的钱包
 * 
 */

interface IERC20 {
    // 查询代币总供应量
    function totalSupply() external view returns (uint256);
    // 查询账户余额
    function balanceOf(address account) external view returns (uint256);
    // 转账
    function transfer(address to, uint256 amount) external returns (bool);
    // 查询授权额度
    function allowances(address owner, address spender) external view returns (uint256);
    // 授权
    function approve(address spender, uint256 amount) external returns (bool);
    // 代扣转账
    function transferFrom(address from, address to, uint256 amount) external returns (bool);

    // 事件：转账
    event Transfer(address indexed from, address indexed to, uint256 value);
    // 事件：授权
    event Approval(address indexed owner, address indexed spender, uint256 value);
}


contract SimpleERC20 is IERC20 {

    // 代币基本信息
    string public name;
    string public symbol;
    uint256 private _totalSupply;

    // 代币合约者(用于增发代币)
    address public owner;

    // 映射账户余额
    mapping(address => uint256) private _balances;
    // 映射授权信息（授权人=> 被授权人 =>授权金额）
    mapping(address => mapping(address => uint256)) private _allowances;

    /**
     * 定义修饰符：仅合约所有者可调用
     */
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }

    constructor(string memory _name, string memory _symbol, uint256 initialSupply) {
        name = _name;
        symbol = _symbol;
        owner = msg.sender;
        // 初始发行代币
        _mint(msg.sender, initialSupply);
    }

    // 查询代币总供应量
    function totalSupply() external view override returns (uint256) {
        return _totalSupply;
    }

    // 查询账户余额
    function balanceOf(
        address account
    ) external view override returns (uint256) {
        return _balances[account];
    }

    // 转账给指定地址
    function transfer(
        address to,
        uint256 amount
    ) external override returns (bool) {
        _transfer(msg.sender, to, amount);
        return true;
    }
    
    // 查询授权额度
    function allowances(address _owner, address spender) external view returns (uint256) {
        return _allowances[_owner][spender];
    }
    
    // 授权其它地址使用代币
    function approve(
        address spender,
        uint256 amount
    ) external override returns (bool) {
        _approve(msg.sender, spender, amount);
        return true;
    }
    
    // 从授权地址转账
    function transferFrom(
        address from,
        address to,
        uint256 amount
    ) external override returns (bool) {
        // 检查授权额度
        uint256 currentAllowance = _allowances[from][msg.sender];
        require(currentAllowance >= amount, "ERC20 transferFrom amount exceeds allowance");
         // 减少授权额度
        unchecked {
            _approve(from, msg.sender, currentAllowance - amount);
        }
        // 执行转账
        _transfer(from, to, amount);
        return true;
    }


    /**
     * 增发代币
     * @param to 接收地址
     * @param amount 增发金额
     */
    function mint(address to,uint256 amount) public onlyOwner {
        _mint(to, amount);
    }

    /**
     * 内部铸造代币函数
     * @param to 接收地址
     * @param amount 增发金额
     */
    function _mint(address to, uint256 amount) internal {
        require(to != address(0), "ERC20 mint to the zero address");
        // 代币总量增加
        _totalSupply += amount;
        // 关闭整数溢出检查以节省gas
        unchecked {
            _balances[to] += amount;
        }
        // 触发转账事件，from地址为0表示铸造
        emit Transfer(address(0), to, amount);
    }

    /**
     * 内部转账函数
     * @param from 转出地址
     * @param to 转入地址
     * @param amount 转账金额
     */
    function _transfer(
        address from,
        address to,
        uint256 amount
    ) internal {
        require(from != address(0), "ERC20 transfer from the zero address");
        require(to != address(0), "ERC20 transfer to the zero address");
        uint256 fromBalance = _balances[from];
        require(fromBalance >= amount, "ERC20 transfer amount exceeds balance");
        // 关闭整数溢出检查以节省gas
        unchecked {
            _balances[from] = fromBalance - amount;
            _balances[to] += amount;
        }
        emit Transfer(from, to, amount);
    }

    /**
     * 内部授权函数
     * @param _owner 授权人
     * @param spender 被授权人
     * @param amount 授权金额
     */
    function _approve(
        address _owner,
        address spender,
        uint256 amount
    ) internal {
        // 授权人不能是零地址
        require(_owner != address(0), "ERC20 approve from the zero address");
        // 被授权人不能是零地址
        require(spender != address(0), "ERC20 approve to the zero address");
        // 记录授权金额
        _allowances[_owner][spender] = amount;
        emit Approval(_owner, spender, amount);
    }

    /**
     * 转移合约所有权
     * @param newOwner 新所有者地址
     */
    function transferOwnership(address newOwner) external onlyOwner {
        require(newOwner != address(0), "New owner is the zero address");
        owner = newOwner;
    }

}