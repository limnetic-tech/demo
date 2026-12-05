// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;

/// Robinhood Chain, chain id 4663. Read at the source by the Leitstand on 27 Nov 2026 (CHAIN_READS notes 1 and 2).
/// Addresses are public contracts of the chain. No address of ours is in this file.
library Addresses {
    address internal constant USDG = 0x5fc5360D0400a0Fd4f2af552ADD042D716F1d168; // the chain's dollar, 6 decimals (a proxy)
    address internal constant MAIN_VAULT = 0xBeEff033F34C046626B8D0A041844C5d1A5409dd; // the chain's main vault (verified as VaultV2)
    address internal constant MAIN_VAULT_ADAPTER = 0x44ABc1d6cCFF2696d98890B92E2157AF242179c2; // the main vault's one adapter and liquidity route (verified as MorphoMarketV1AdapterV2)
    address internal constant MORPHO = 0x9D53d5E3bd5E8d4Cbfa6DB1ca238AEA02E651010; // the lending contract (verified as Morpho)
    address internal constant VAULT_V2_FACTORY = 0x0FBad98595b0186dA120E41f77C102beb49f803c; // creates vaults of the same code as the main vault
    address internal constant MARKET_ADAPTER_FACTORY = 0x79370Ed003CE325C088E530d5e8655c99c2993e1; // MorphoMarketV1AdapterV2Factory
    address internal constant VAULT_V1_ADAPTER_FACTORY = 0x7a91222F3f7B927bB8fb624593Ca86e111C2F85e; // MorphoVaultV1AdapterFactory
    address internal constant ADAPTER_REGISTRY = 0xe785a2eFD384BA7B95BaEd3851BC76aeD67C676f; // Morpho's adapter registry
    address internal constant IRM = 0x2BD3d5965B26B51814AC95127B2b80dD6CcC0fa1; // the rate model of all five markets
    address internal constant USDE = 0x5d3a1Ff2b6BAb83b63cd9AD0787074081a52ef34; // collateral of the liquidity market
    address internal constant ORACLE_USDE = 0xE64849bd4AD03DfaBbe02bb521de19997a19055f; // price source: a fixed 1.00 with a 16-hour switch to a market feed
    address internal constant SYRUP_USDG = 0x40858070814a57FdF33a613ae84fE0a8b4a874f7; // collateral
    address internal constant ORACLE_SYRUP_USDG = 0x152c638fad68913739Ee19Ba8eF47fAEB09DCa91; // price source: the issuer's exchange rate from a feed
    address internal constant MGLO = 0xFEd493F38c1aAcb4EA4e6A11F8b9287849EE0096; // collateral of two markets
    address internal constant ORACLE_MGLO_A = 0xD32146a0C1E4B79fD8D9ebcd4Adc66b2B7397D4d; // price source: a posted price lowered by 2%
    address internal constant ORACLE_MGLO_B = 0xCb6EdD02FDB9b0f2893e590eBeD889214F4Df650; // price source: the same posted price lowered by 6%
    address internal constant SP_USDG = 0xde770c84FE66E063336b31737cFE9790f18c4087; // collateral
    address internal constant ORACLE_SP_USDG = 0xe694c531F65c4BaBc88A52d7178476e095e51574; // price source: the token's own conversion rate
    address internal constant ARB_SYS = 0x0000000000000000000000000000000000000064; // the chain's system contract
    uint256 internal constant LLTV = 915000000000000000; // 91.5%, the limit of all five markets
}
