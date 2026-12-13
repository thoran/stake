# PROPOSED

What is undecided. Jobs decided upon go in TODO, and the direction in ROADMAP.md; neither exists yet.

## Market status

Whether market status gets a value object of its own, covering both markets.

The US has an endpoint for it: Stake::Client::US#utils_market_status asks /utils/marketStatus, which answers with the status under response.status.current. The ASX has none: its status comes as the marketStatus field of a quote, from Stake::Client::ASX#asx_instrument_quote_two given the symbol ASX, ASX Limited's own.

1. A value object, Stake::MarketStatus, found for a market, which reads the ASX's status from that quote, so as both markets are asked the same way.
2. No value object: the two client calls stand as they are, each response read by its caller.

The first is favoured: without it, every caller has to know where the ASX's status is to be found.
