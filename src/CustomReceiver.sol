// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {CCIPReceiver} from
    "@chainlink/contracts-ccip/contracts/applications/CCIPReceiver.sol";
import {Client} from
    "@chainlink/contracts-ccip/contracts/libraries/Client.sol";

contract CustomReceiver is CCIPReceiver {

    string public receivedMessage;
    address public sender;

    constructor(address router) CCIPReceiver(router) {}

    function _ccipReceive(
        Client.Any2EVMMessage memory message
    ) internal override {
        receivedMessage = abi.decode(message.data, (string));
        sender = abi.decode(message.sender, (address));
    }
}
