// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Todo {

    struct Task {
        string text;
        bool completed;
    }

    Task[] public tasks;

    function createTask(string memory _text) public {
        tasks.push(Task(_text, false));
    }

    function completeTask(uint index) public {
        tasks[index].completed = true;
    }
}