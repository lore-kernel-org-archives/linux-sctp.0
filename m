Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643798;
	b=V6lZvXVTwRXIJLbsEqGQHn/z1dhPOYzFjQXFFWZwXWhxy2WozN6G0Z9EoxOXNPz9Bc3w
	 OBemKS+YxbxWZEeyCYgKBZw3C2KuxX5Ke0zeXK0O26UPAy6fh08KorJhi6dQX1FaDezOJ
	 jnWkx3lScxTPbv2zgnNQTxz7RWD83KWSfr62sb3+ttw9DdryZuoU5SJSjs2vp8VmQEe9I
	 +hvb3VrnrhSLd6CTi6axSi8b6muD752knB8FJLtqOdjJbiAWohIVRYlaXv6CODpb6k2F3
	 8T2w8kMdYvflPX+yLMyRL5y0y76PiYTEoyAHH5rRdlIfppbAwcsTTPhHI2CWOUIoAuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643798;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ApByWrJ5kb3pMen9v5wY+RIWP1XEO1a5yezv5+C98ok=;
	b=Yt/ZyCYLRIC41o3DWblm3bFIoksCbPAxEscfvITyUTPZEdbYq2O6Aq2+jyJCeZe7upjN
	 CMBFuK+o6QtrvnzEHwOPHK5eo0l+7Rn1Iv6rMc2oloQXrh08esUkHUWvHcy0ndlwPOY1M
	 KrCqH2jHWI2yQnK5iJ6JOHvtn38sYtmSz7L+ZN/VaT8Y71fsbZLH5mwQxbs6lLrJCwdyS
	 DmeVKSaCgx0YMxF018oRf+PaToFC2yIDpS3aeitp51Oq0eF7zqn2YYnI4Bg+eW8gGZ8IQ
	 tEPeaKE7Fg0g2cnbNHuGzZdcPg6C899hUrMx0qK4GH00t6ZpBjeNIwXkWSo/Xwv2iLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huBrcuPN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991EC606A6A1;
	Wed, 30 Dec 2026 15:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huBrcuPN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C7AD1F000E8;
	Wed, 30 Dec 2026 15:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643798;
	bh=ApByWrJ5kb3pMen9v5wY+RIWP1XEO1a5yezv5+C98ok=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=huBrcuPN1xotIWEW7lLIM2WjlNUf8CA0rvuYWNqADcfwBVIKkTqMeFrjY6WJGUyo1
	 T5Bwf7iPkCOKlu1PX8jTZQHcWbH9sBk4H56wBnre6UaVxoH/UVmi1lZIZgreGT1w7D
	 opI2YiupPbrMA1zrf0EIGmrLo7om9ZQfdaUcU9laNQ/HgZ9lu3RollcC4mBQ7YsnBl
	 ztp4WCVcXs9WTnpwM9pjBuD4SU3000ptgqb9DED8nxciqr8SL6oF2iVjcsXqkAcDg9
	 dpWDRW1gG/2FtaPfj4W/RY3itfGhQ4VDqB8U9NZGNtbhuqna7lHJpzTmuqBG46z6pt
	 I3IeYrqQ215fw==
Subject: Re: [PATCH net v3 09/10] selftests: net: sctp: test RTT measurement
 after the timed chunk is abandoned
From: netdev-bot+sashiko@kernel.org
To: austin.linux@gmail.com
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, zhangminghui01@kylinos.cn
Date: Wed, 30 Dec 2026 15:16:37 +0000
Message-ID: <179864379722.2435140.9077224256099616605@kernel.org>
In-Reply-To: <20261226231437.304988-10-austin.linux@gmail.com>
References: <20261226231437.304988-10-austin.linux@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The 1.5x SRTT check in test_rtt_abandon()
  (tools/testing/selftests/net/sctp_ifwdtsn.c) can fail on a correct…
- [Low] In main() of tools/testing/selftests/net/sctp_ifwdtsn.c, the
  patch widens the SCTP_DELAYED_SACK block to `if (t->unsent_tail ||…
- [Low] selftests: net: sctp: test_rtt_abandon() stalls 7s polling
  immutable counter

--

selftests: net: sctp: test RTT measurement after the timed chunk is abandoned

This commit adds four rtt_abandon cases to the sctp_ifwdtsn selftest, in which
PR-SCTP abandons the chunk the client is timing for RTT. The link delay is
then raised from 50 ms to 150 ms each way, and after eight pings the smoothed
RTT must be at least 1.5 times its old value. The cases cover expiry found by
a SACK (I-DATA and DATA), expiry found by T3-rtx, and priority pruning.

> diff --git a/tools/testing/selftests/net/sctp_ifwdtsn.c b/tools/testing/selftests/net/sctp_ifwdtsn.c
> index bb9a01d8fc1f7..a14ae13ea6999 100644
> --- a/tools/testing/selftests/net/sctp_ifwdtsn.c
> +++ b/tools/testing/selftests/net/sctp_ifwdtsn.c

[ ... ]

> @@ -748,6 +768,79 @@ static bool set_delay(const char *netns, const char *delay)

[ ... ]

> +static int test_rtt_abandon(int cfd, const char *netns,
> +			    const unsigned char *small)
> +{

[ ... ]

> +	srtt = client_srtt(cfd);
> +	if (!set_delay(netns, RTT_DELAY))
> +		return KSFT_FAIL;
> +	for (i = 0; i < RTT_PINGS; i++) {
> +		send_msg(cfd, 0, false, MARKER, sizeof(MARKER), 0);
> +		if (!wait_acked(cfd)) {
> +			printf("client: data not acked\n");
> +			return KSFT_FAIL;
> +		}
> +	}
> +	/* spinfo_srtt is in jiffies, so compare it with itself: the new
> +	 * round trip is three times the old, and the pings take the SRTT
> +	 * to about twice its old value, as little as exactly twice at
> +	 * HZ=100 after rounding, so check for 1.5 times.
> +	 */
> +	new_srtt = client_srtt(cfd);
> +	printf("srtt %d before the delay change, %d after\n", srtt, new_srtt);
> +	if (new_srtt <= srtt || 2 * new_srtt < 3 * srtt) {

[Severity: Medium]
Can this check in test_rtt_abandon() fail on a correct kernel if the single
warmup is delayed?

In rtt_abandon, rtt_abandon_data and rtt_abandon_t3, the baseline srtt comes
from one RTT sample, the WARMUP message sent in main(). The first sample sets
the SRTT directly:

net/sctp/transport.c:sctp_transport_update_rto() {
    ...
	} else {
    ...
		tp->srtt = rtt;
		tp->rttvar = rtt >> 1;
	}
    ...
}

The test doesn't check that this value is close to the configured 100 ms
round trip.

Each later ping only moves the average by 1/8:

			tp->srtt = tp->srtt - (tp->srtt >> rto_alpha)
				+ (rtt >> rto_alpha);

An inflated baseline therefore raises the 1.5x threshold faster than eight
pings can raise the average.

For example, at HZ=1000 with pings of 310 jiffies, a warmup of 200 jiffies
gives:

    213, 225, 235, 244, 252, 259, 265, 270

Then 2 * 270 < 3 * 200, and the test reports "client did not measure the new
RTT" although every ping was measured. A warmup that is only about 75 ms late
is enough to trigger this, and with an RTO.Min of 1000 ms it isn't
retransmitted, so nothing else flags it.

Would it make sense to send several warmups, compare against the known link
delay, or retry when the baseline is too high?

> +		printf("client did not measure the new RTT\n");
> +		return KSFT_FAIL;
> +	}
> +	return KSFT_PASS;
> +}

[ ... ]

> @@ -801,7 +894,7 @@ int main(int argc, char **argv)
>  		       sizeof(t->pd_point), "SCTP_PARTIAL_DELIVERY_POINT");
>  		subscribe(lfd, SCTP_PARTIAL_DELIVERY_EVENT);
>  	}
> -	if (t->unsent_tail) {
> +	if (t->unsent_tail || t->rtt_abandon) {
>  		/* One SACK for the first flight, so that none of it is still
>  		 * in flight when the message is abandoned.
>  		 */

[Severity: Low]
This isn't a runtime bug, but should this comment in main() be extended now
that the SCTP_DELAYED_SACK block also covers t->rtt_abandon?

For rtt_abandon_t3 and rtt_abandon_prio the comment says the opposite of what
happens. nft drops the whole message, and the timed chunk has to be unacked
and still in flight when T3-rtx or pruning abandons it. test_rtt_abandon()
says as much for the T3 case:

	case RTT_T3:	/* nft drops it, so no SACK comes before T3-rtx */

The comment also doesn't mention what the option does for the RTT tests,
where the 10 ms SACK delay keeps the RTT samples of the single-chunk pings
close to the link round trip.

[ ... ]

> @@ -748,6 +768,79 @@ static bool set_delay(const char *netns, const char *delay)
>  	return false;
>  }
>  
> +/* The client's smoothed RTT to the server, in jiffies. */
> +static int client_srtt(int fd)
> +{
> +	struct sctp_paddrinfo pi = {};
> +	socklen_t len = sizeof(pi);
> +	struct sockaddr_in *sin = (struct sockaddr_in *)&pi.spinfo_address;
> +
> +	sin->sin_family = AF_INET;
> +	sin->sin_port = htons(SRV_PORT);
> +	inet_pton(AF_INET, SRV_ADDR, &sin->sin_addr);
> +	if (getsockopt(fd, SOL_SCTP, SCTP_GET_PEER_ADDR_INFO, &pi, &len) < 0)
> +		die("SCTP_GET_PEER_ADDR_INFO");
> +	return pi.spinfo_srtt;
> +}
> +
> +/* After the chunk being timed is abandoned, the client has to time later
> + * chunks and pick up the higher RTT.
> + */
> +static int test_rtt_abandon(int cfd, const char *netns,
> +			    const unsigned char *small)
> +{
> +	int i, srtt, new_srtt, policy = SCTP_PR_SCTP_TTL;
> +
> +	switch (t->rtt_abandon) {
> +	case RTT_SACK:	/* acked only after the lifetime runs out */
> +	case RTT_T3:	/* nft drops it, so no SACK comes before T3-rtx */
> +		send_msg(cfd, 1, false, small, 3 * MAXSEG, SCTP_PR_SCTP_TTL);
> +		break;
> +	case RTT_PRIO:
> +		/* nft drops the first, and the second doesn't fit in the
> +		 * send buffer with it.
> +		 */
> +		policy = SCTP_PR_SCTP_PRIO;
> +		send_msg(cfd, 1, false, small, RTT_PRIO_LEN, policy);
> +		send_msg(cfd, 0, false, small, RTT_PRIO_LEN, policy);
> +		break;
> +	}
> +	if (!wait_abandoned_policy(cfd, 1, policy, true) ||
> +	    !wait_acked(cfd)) {
> +		printf("client: message was not abandoned\n");
> +		return KSFT_FAIL;
> +	}
> +	/* Only a chunk that was sent can have been timed.  A message with
> +	 * a lifetime can expire first; the prioritized one can't.
> +	 */
> +	if (!wait_abandoned_policy(cfd, 1, policy, false)) {
> +		printf("client: message was abandoned before it was sent\n");
> +		return t->rtt_abandon == RTT_PRIO ? KSFT_FAIL : KSFT_SKIP;
> +	}
> +	srtt = client_srtt(cfd);
> +	if (!set_delay(netns, RTT_DELAY))
> +		return KSFT_FAIL;
> +	for (i = 0; i < RTT_PINGS; i++) {
> +		send_msg(cfd, 0, false, MARKER, sizeof(MARKER), 0);
> +		if (!wait_acked(cfd)) {
> +			printf("client: data not acked\n");
> +			return KSFT_FAIL;
> +		}
> +	}
> +	/* spinfo_srtt is in jiffies, so compare it with itself: the new
> +	 * round trip is three times the old, and the pings take the SRTT
> +	 * to about twice its old value, as little as exactly twice at
> +	 * HZ=100 after rounding, so check for 1.5 times.
> +	 */
> +	new_srtt = client_srtt(cfd);
> +	printf("srtt %d before the delay change, %d after\n", srtt, new_srtt);
> +	if (new_srtt <= srtt || 2 * new_srtt < 3 * srtt) {
> +		printf("client did not measure the new RTT\n");
> +		return KSFT_FAIL;
> +	}
> +	return KSFT_PASS;
> +}
> +
>  static int client_socket(const char *netns)
>  {
>  	int self, other, fd;

[Severity: Low]
This isn't a correctness bug, but does the second
wait_abandoned_policy() call in test_rtt_abandon() need to poll?

By this point wait_abandoned_policy(cfd, 1, policy, true) has seen the
message abandoned and wait_acked() has seen nothing left unacked, so
sprstat_abandoned_sent is already final. For the TTL cases,
sctp_chunk_abandoned() counts the message once, as either sent or
unsent, and then sets chunk->msg->abandoned. For RTT_PRIO, the pruning
is done synchronously from the second send_msg().

If the message expired before any of it was sent,
sprstat_abandoned_sent is 0 and stays 0. wait_abandoned_policy() then
calls getsockopt(SCTP_PR_ASSOC_STATUS) every 10 ms until deadline()
expires:

	return now_ms() + TIMEOUT_MS + 2 * t->rto;

With TIMEOUT_MS at 5000 and RTT_RTO at 1000, that is a 7 second stall
before the test returns KSFT_SKIP, or KSFT_FAIL for RTT_PRIO. The skip
path is most likely to be taken on a slow or loaded CI runner, and up to
three of the four new cases can hit it in one run.

The result is still right, only late. Could this be a single read of
sprstat_abandoned_sent instead, along the lines of the existing
abandoned_unsent() helper?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226231437.304988-1-austin.linux%40gmail.com
