// SPDX-License-Identifier: MIT
//  SPDX许可证标识符，表示此代码使用MIT许可证
pragma solidity ^0.8.19;
// 声明Solidity版本，这里要求0.8.19或更高版本

// NFT合约定义
contract MyNFT {
    // 公共变量
    string public name = "My NFT Collection"; // NFT集合名称
    string public symbol = "MNFT"; // NFT代币符号
    uint256 public totalSupply = 0; // 当前已铸造的NFT数量
    uint256 public maxSupply = 1000; // NFT最大供应量
    uint256 public mintPrice = 0.001 ether; // 铸造价格
    address public owner; // 合约所有者地址

    // 映射存储
    mapping(uint256 => address) private _owners; // 存储每个tokenId对应的所有者地址
    mapping(address => uint256) private _balances; // 存储每个地址拥有的NFT数量
    mapping(uint256 => address) private _tokenApprovals; // 存储每个tokenId的授权地址
    mapping(address => mapping(address => bool)) private _operatorApprovals; // 存储地址对地址的操作授权

    // 事件定义
    event Transfer(address indexed from, address indexed to, uint256 indexed tokenId); // 转移事件
    event Approval(address indexed owner, address indexed approved, uint256 indexed tokenId); // 授权事件
    event ApprovalForAll(address indexed owner, address indexed operator, bool approved); // 批量授权事件

    // 修饰器：仅允许合约所有者调用
    modifier onlyOwner() {
        require(msg.sender == owner, "Not the owner"); // 检查调用者是否为所有者
        _; // 执行原函数
    }

    // 构造函数
    constructor() {
        owner = msg.sender; // 设置合约部署者为所有者
    }

    // 获取地址拥有的NFT数量
    function balanceOf(address owner) public view returns (uint256) {
        require(owner != address(0), "Address zero is not a valid owner"); // 检查地址是否为零地址
        return _balances[owner]; // 返回地址的NFT余额
    }

    // 获取tokenId对应的所有者地址
    function ownerOf(uint256 tokenId) public view returns (address) {
        address owner = _owners[tokenId]; // 从映射中获取所有者地址
        require(owner != address(0), "Token does not exist"); // 检查token是否存在
        return owner; // 返回所有者地址
    }

    // 转移NFT所有权
    function transferFrom(address from, address to, uint256 tokenId) public {
        // 检查调用者是否为所有者或被授权
        require(_isApprovedOrOwner(msg.sender, tokenId), "Not approved or owner");
        require(to != address(0), "Transfer to the zero address"); // 检查目标地址是否为零地址

        _transfer(from, to, tokenId); // 执行转移操作
    }

    // 授权地址操作指定的NFT
    function approve(address to, uint256 tokenId) public {
        address owner = ownerOf(tokenId); // 获取token的所有者
        require(to != owner, "Approving to current owner"); // 检查授权地址是否为当前所有者
        // 检查调用者是否为所有者或被授权的操作符
        require(msg.sender == owner || isApprovedForAll(owner, msg.sender), "Not owner or approved for all");

        _tokenApprovals[tokenId] = to; // 设置授权地址
        emit Approval(owner, to, tokenId); // 触发授权事件
    }

    // 批量授权地址操作所有NFT
    function setApprovalForAll(address operator, bool approved) public {
        require(operator != msg.sender, "Approving self as operator"); // 检查操作符是否为自己
        _operatorApprovals[msg.sender][operator] = approved; // 设置批量授权
        emit ApprovalForAll(msg.sender, operator, approved); // 触发批量授权事件
    }

    // 获取tokenId的授权地址
    function getApproved(uint256 tokenId) public view returns (address) {
        require(_owners[tokenId] != address(0), "Token does not exist"); // 检查token是否存在
        return _tokenApprovals[tokenId]; // 返回授权地址
    }

    // 检查地址是否被授权操作所有NFT
    function isApprovedForAll(address owner, address operator) public view returns (bool) {
        return _operatorApprovals[owner][operator]; // 返回授权状态
    }

    // 安全转移NFT（无数据）
    function safeTransferFrom(address from, address to, uint256 tokenId) public {
        safeTransferFrom(from, to, tokenId, ""); // 调用带数据的安全转移函数
    }

    // 安全转移NFT（带数据）
    function safeTransferFrom(address from, address to, uint256 tokenId, bytes memory data) public {
        transferFrom(from, to, tokenId); // 执行转移操作
        // 检查接收地址是否能处理ERC721接收
        require(_checkOnERC721Received(from, to, tokenId, data), "Transfer to non ERC721Receiver");
    }

    // 铸造NFT
    function mint() public payable {
        require(totalSupply < maxSupply, "Max supply reached"); // 检查是否达到最大供应量
        require(msg.value >= mintPrice, "Insufficient funds"); // 检查支付金额是否足够

        uint256 tokenId = totalSupply + 1; // 生成新的tokenId
        _mint(msg.sender, tokenId); // 执行铸造操作
    }

    // 提取合约余额（仅所有者）
    function withdraw() public onlyOwner {
        payable(owner).transfer(address(this).balance); // 将合约余额转移给所有者
    }

    // 设置铸造价格（仅所有者）
    function setMintPrice(uint256 newPrice) public onlyOwner {
        mintPrice = newPrice; // 更新铸造价格
    }

    // 设置最大供应量（仅所有者）
    function setMaxSupply(uint256 newMaxSupply) public onlyOwner {
        // 检查新的最大供应量是否大于等于当前已铸造数量
        require(newMaxSupply >= totalSupply, "New max supply cannot be less than current total supply");
        maxSupply = newMaxSupply; // 更新最大供应量
    }

    // 内部转移函数
    function _transfer(address from, address to, uint256 tokenId) internal {
        require(ownerOf(tokenId) == from, "From address is not the owner"); // 检查发送者是否为所有者
        require(to != address(0), "Transfer to the zero address"); // 检查目标地址是否为零地址

        _balances[from] -= 1; // 减少发送者的余额
        _balances[to] += 1; // 增加接收者的余额
        _owners[tokenId] = to; // 更新token的所有者

        delete _tokenApprovals[tokenId]; // 清除token的授权

        emit Transfer(from, to, tokenId); // 触发转移事件
    }

    // 内部铸造函数
    function _mint(address to, uint256 tokenId) internal {
        require(to != address(0), "Mint to the zero address"); // 检查接收地址是否为零地址
        require(_owners[tokenId] == address(0), "Token already minted"); // 检查token是否已铸造

        _balances[to] += 1; // 增加接收者的余额
        _owners[tokenId] = to; // 设置token的所有者
        totalSupply += 1; // 增加总供应量

        emit Transfer(address(0), to, tokenId); // 触发转移事件（从零地址转移）
    }

    // 检查地址是否为所有者或被授权
    function _isApprovedOrOwner(address spender, uint256 tokenId) internal view returns (bool) {
        address owner = ownerOf(tokenId); // 获取token的所有者
        // 检查调用者是否为所有者、被授权地址或被批量授权的操作符
        return (spender == owner || getApproved(tokenId) == spender || isApprovedForAll(owner, spender));
    }

    // 检查接收地址是否能处理ERC721接收
    function _checkOnERC721Received(address from, address to, uint256 tokenId, bytes memory data) private returns (bool) {
        if (to.code.length > 0) { // 检查接收地址是否为合约
            try IERC721Receiver(to).onERC721Received(msg.sender, from, tokenId, data) returns (bytes4 retval) {
                // 检查返回值是否正确
                return retval == IERC721Receiver.onERC721Received.selector;
            } catch {
                revert("Transfer to non ERC721Receiver"); // 如果调用失败，回滚交易
            }
        } else {
            return true; // 非合约地址默认返回true
        }
    }

    // 获取token的URI（元数据地址）
    function tokenURI(uint256 tokenId) public pure returns (string memory) {
        // 拼接IPFS路径，返回元数据URI
        return string(abi.encodePacked("ipfs://QmXYZ/", uint2str(tokenId), ".json"));
    }

    // 将uint256转换为字符串
    function uint2str(uint256 _i) internal pure returns (string memory) {
        if (_i == 0) {
            return "0"; // 处理0的情况
        }
        uint256 j = _i;
        uint256 length;
        // 计算数字的长度
        while (j != 0) {
            length++;
            j /= 10;
        }
        bytes memory bstr = new bytes(length); // 创建对应长度的字节数组
        uint256 k = length;
        // 将数字转换为字符串
        while (_i != 0) {
            bstr[--k] = bytes1(uint8(48 + _i % 10)); // ASCII码转换
            _i /= 10;
        }
        return string(bstr); // 返回转换后的字符串
    }
}

// ERC721接收接口
interface IERC721Receiver {
    // 接收ERC721代币的回调函数
    function onERC721Received(address operator, address from, uint256 tokenId, bytes calldata data) external returns (bytes4);
}