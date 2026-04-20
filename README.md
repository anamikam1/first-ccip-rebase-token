A Cross chain rebase token
1. Create a protocol that allows users to deposit into a vault and in return, receves rebase tokens that represent their underlying balance
2. Create a rebase token where the balanceOf function is dynamic. The balance increases linearly with time. The balanceOf function is a view function. Mint tokens to our users every time they perform an action (minting, burning, transferring or bridging)
3. 