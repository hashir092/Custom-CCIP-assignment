// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {IRouterClient} from
    "@chainlink/contracts-ccip/contracts/interfaces/IRouterClient.sol";
import {Client} from
    "@chainlink/contracts-ccip/contracts/libraries/Client.sol";

contract CustomSender {
    IRouterClient public router;

    constructor(address _router) {
        router = IRouterClient(_router);
    }

    function sendMessage(
        uint64 chainSelector,
        address receiver,
        string memory message
    ) public payable {
        Client.EVM2AnyMessage memory data = Client.EVM2AnyMessage({
            receiver: abi.encode(receiver),
            data: abi.encode(message),
            tokenAmounts: new Client.EVMTokenAmount[](0),
            extraArgs: "",
            feeToken: address(0)
        });

        uint256 fee = router.getFee(chainSelector, data);
        require(msg.value >= fee, "Insufficient fee");

        router.ccipSend{value: fee}(chainSelector, data);
    }
}
