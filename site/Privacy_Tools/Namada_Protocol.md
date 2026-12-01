[![Edit Page](https://img.shields.io/badge/Edit-blue)](https://github.com/zechub/zechub/edit/main/site/Privacy_Tools/Namada_Protocol.md)

# Namada Protocol

![Namada Logo](/content-images/logo-2067e2533d.webp)


## What is Namada?

<div className="my-8 w-full aspect-video max-w-3xl mx-auto rounded-2xl overflow-hidden shadow-lg bg-black">
  <iframe
    className="w-full h-full"
    src="https://www.youtube.com/embed/Wg_WtPdBig0"
    title="Zcash Explained: Namada-Zcash Strategic Alliance"
    allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
    allowFullScreen
    loading="lazy"
  />
</div>

Namada Protocol serves as a Layer 1 platform based on proof-of-stake consensus, designed to provide interchain asset-agnostic privacy. Through the Inter-Blockchain Communication (IBC) protocol, Namada seamlessly integrates with fast-finality chains, enabling smooth interoperability. Additionally, Namada establishes a trustless two-way bridge with Ethereum, facilitating secure and reliable communication between the two networks.

Namada prioritizes privacy by implementing an enhanced iteration of the Multi-Asset Shielded Pool (MASP) circuit. This upgraded version enables all types of assets, including both fungible and non-fungible tokens, to utilize a shared shielded set just exactly as that of Zcash. As a result, the act of transferring supported assets on Namada becomes distinct as it becomes difficult to identify due to the high level of privacy involved. Also, the latest update to the Multi Asset Shielded Pool circuit enables shielded set rewards which is a groundbreaking feature or incentive that allocates resources to promote privacy as a public good.

## Current Status (2026)

> **TL;DR:** Namada mainnet is live. It launched on 3 December 2024 and finished its five-phase rollout in mid-2025, so shielding, shielding rewards and NAM transfers are all enabled. Connections today run over IBC; an Ethereum connection is still on the roadmap.

- **Mainnet launch:** Genesis was on 3 December 2024, starting Phase 1 (proof-of-stake and governance). Source: [Namada Mainnet is Live](https://namada.net/blog/namada-mainnet-is-live)
- **Rollout complete:** The Namada team declared the mainnet launch complete on 20 June 2025, with NAM transfers enabled. Source: [Namada Mainnet Launch is Complete](https://namada.net/blog/namada-mainnet-launch-is-complete)
- **Shielding rewards:** Enabled by on-chain governance in Phase 4. Source: [Namada mainnet launch phases](https://namada.net/mainnet-launch)
- **Bridges:** Namada is IBC-compatible today (assets such as ATOM, OSMO, TIA, USDC via Noble, UM, NYM and NTRN). Ethereum, Solana and Bitcoin connections are planned via bridges such as IBC Eureka and Wormhole, so the Ethereum bridge described below is the original design, not a live feature. Source: [Namada post-launch roadmap](https://namada.net/blog/namada-roadmap)
- **Zcash alliance:** The ZEC-to-NAM shielded airdrop tooling (ZAIR), funded by a Zcash Community Grant, completed its final milestone in April 2026. A ZEC bridge to Namada is still future work. Source: [ZEC-NAM shielded airdrop grant thread](https://forum.zcashcommunity.com/t/grant-application-zec-nam-shielded-airdrop-protocol/52759)

## Ethereum Bridge + IBC Compatible

The integration of the Ethereum bridge into Namada eliminates the need for a separate protocol, as it becomes an integral part of the Namada ecosystem. Validators within Namada are entrusted with running the bridge alongside the core Namada protocol. These validators also serve as relayers when it comes to transferring assets to Namada, making the involvement of additional actors unnecessary. On the other hand, when transferring assets to Ethereum, external parties (known as relayers) are involved, although they bear no responsibility for validating or securing the bridge.

![Ethereum Bridge Diagram](/content-images/image-0fd8f754ba.webp)

Namada Protocol also has the ability to seamlessly connect with any fast-finality chain that supports the Inter-Blockchain Communication (IBC) protocol. When it comes to interoperating with Ethereum, Namada implements a specialized and secure Ethereum bridge that operates in a trustless manner. This bridge is carefully designed to prioritize safety by enforcing flow controls for all bridge connections and treating any faulty Ethereum transfers as a serious offense that can result in slashing penalties.

## Shielded Set Rewards

In the latest update of the [Namada Protocol](https://namada.net/blog/what-is-namada), users who hold shielded assets are incentivized to actively participate in the shared shielded set. This is made possible through the integration of the updated MASP circuit, which now includes the innovative Convert Circuit. By leveraging this new feature, Namada encourages users to contribute to the shared shielded set by holding shielded assets.

In Namada, the shielded set is considered a non-exclusive and anti-rivalrous public good. This means that as more individuals utilize shielded transfers, the level of privacy guarantees improves for each participant. The protocol recognizes the importance of collective adoption and participation in enhancing privacy for all users. Therefore, by incentivizing users to hold shielded assets and contribute to the shared shielded set, Namada fosters a stronger and more robust privacy ecosystem.

## Shielded Assets Transaction

The MASP ([Multi-Asset Shielded Pool](https://docs.namada.net/users/shielded-accounts)) extends Zcash's Sapling circuit to support shielded transfers of native and non-native assets. Sharing a pool does not mean that privacy is independent of an asset's usage. Namada's documentation explains that assets of the same kind share an anonymity set, and that public shielding and unshielding patterns can still reveal an asset's origin.

![Shielded Assets Transaction Diagram](/content-images/image-1-512c639d56.webp)

For example, if only one account shields BTC and later withdraws it to the same account, those public entry and exit points can be linked even if the funds moved privately inside the MASP. When more accounts shield BTC, a later withdrawal could instead belong to any of those accounts. The relevant participation and transaction pattern matter; the size of the shared pool alone does not guarantee identical privacy for every asset.

## Less Fees and Fast Transactions

Namada combines two key elements to deliver fast transaction speed and finality: fast-proof generation and modern Byzantine Fault Tolerant (BFT) consensus. These two features enable Namada to achieve a transaction processing rate comparable to Visa, a well-known payment network recognized for its high throughput capabilities. Fast-proof generation refers to the efficient production of cryptographic proofs that validate the correctness and integrity of transactions on the Blockchain. By employing advanced techniques and optimizations, Namada Protocol minimizes the computational overhead required to generate these proofs, resulting in swift verification and confirmation of transactions.

Additionally, Namada utilizes modern BFT consensus algorithms, which ensure the integrity and agreement of transactions across the network. These consensus mechanisms enable Namada to reach a consensus on the order and validity of transactions, providing a strong guarantee of finality. With finality, transactions are considered irreversible, reducing the risk of double-spending or transaction rollback. Namada follows a similar approach to Anoma, another protocol known for its scalability solutions. Namada adopts fractal instances, which allow for the creation of nested chains within the main blockchain. This fractal structure enables horizontal scaling by distributing the load across multiple instances, enhancing the overall capacity and performance of the network.

## Namada and Zcash Strategic Alliance

According to a recent publication which can be found [Namada Protocol Blog](https://namada.net/blog/rfc-proposal-for-a-strategic-alliance-between-namada-and-zcash), the team behind Namada Protocol is excited to present a proposal and request-for-comment (RFC) for a strategic alliance between the Namada and Zcash assets, chains, and communities.

![Namada-Zcash Strategic Alliance Diagram](/content-images/image-2-68804c60f3.webp)

The proposed alliance encompasses three primary elements. Firstly, there is a grants pool that will be created to provide funding for projects that bring advantages to both Zcash and Namada. Secondly, an airdrop of NAM tokens will be allocated to ZEC holders. Lastly, a plan is in place to establish a trust-minimized bridge connecting Zcash and Namada. Once implemented, this bridge will enable ZEC holders, referred to as Zolders, to utilize their ZEC on Namada. Furthermore, Zolders will have the opportunity to access the wider Cosmos and Ethereum ecosystems through Namada. You can learn more about the strategic alliance on [Zcash Community Forum](https://forum.zcashcommunity.com/t/rfc-proposal-for-a-strategic-alliance-between-namada-and-zcash/44372)

## Reference Links

- [Namada Protocol Official Video](https://www.youtube.com/watch?v=Wg_WtPdBig0)
- [Namada Protocol Official Website](https://namada.net/)
- [Namada Blog](https://namada.net/blog)
- [Namada Docs](https://docs.namada.net/)
