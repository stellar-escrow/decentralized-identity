// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title Decentralized Identity
/// @notice Self-sovereign identity with verifiable credentials
contract DecentralizedIdentity {
    struct DID { string did; address owner; uint256 created; bool active; }
    struct Credential { address issuer; address subject; bytes32 credentialHash; uint256 issued; bool revoked; }

    mapping(address => DID) public identities;
    mapping(bytes32 => Credential) public credentials;
    mapping(address => bool) public authorizedIssuers;
    uint256 public identityCount;
    uint256 public credentialCount;

    event IdentityCreated(address indexed owner, string did);
    event CredentialIssued(bytes32 indexed hash, address indexed issuer, address indexed subject);
    event CredentialRevoked(bytes32 indexed hash);

    function createIdentity(string memory did) external {
        require(!identities[msg.sender].active, "Identity exists");
        require(bytes(did).length > 0, "Empty DID");
        identities[msg.sender] = DID(did, msg.sender, block.timestamp, true);
        identityCount++;
        emit IdentityCreated(msg.sender, did);
    }

    function authorizeIssuer(address issuer) external {
        require(identities[msg.sender].active, "No identity");
        authorizedIssuers[issuer] = true;
    }

    function issueCredential(address subject, bytes32 credentialHash) external {
        require(authorizedIssuers[msg.sender], "Not authorized");
        require(identities[subject].active, "Subject has no identity");
        credentials[credentialHash] = Credential(msg.sender, subject, credentialHash, block.timestamp, false);
        credentialCount++;
        emit CredentialIssued(credentialHash, msg.sender, subject);
    }

    function verifyCredential(bytes32 credentialHash) external view returns (bool, address, address) {
        Credential storage cred = credentials[credentialHash];
        if (cred.issuer == address(0)) return (false, address(0), address(0));
        return (!cred.revoked, cred.issuer, cred.subject);
    }

    function revokeCredential(bytes32 credentialHash) external {
        Credential storage cred = credentials[credentialHash];
        require(cred.issuer == msg.sender, "Not issuer");
        cred.revoked = true;
        emit CredentialRevoked(credentialHash);
    }
}
