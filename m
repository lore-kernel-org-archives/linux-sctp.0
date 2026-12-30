Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643797;
	b=S3ZbRffhLzDfkPLaBki/akeg0syXGhZV7uiU3smmCoh/+RSqu0TYTPyo609xIMGLO7yS
	 M3XGcXuuxnbzVoXqk0SWtAymvL2qvXbo2ssYHFkgytwHCVBOVdZPBDVbXI/RYLamD4iBM
	 D4LbVBcfFImAqKwdMFoTN4PKT5tpHIQ62dMVsebk5QCvvLugbp6JJMdohazEgUs3tRzt3
	 Hjd0/+scTMYUWY691EiZ5gNcpRs/iriImQclKg3ST+WZSIrqGKX5NvYHR0zuSpBBBYqQd
	 //UU7lSXHGUk1RkxoX/rp1INSoa1fZ1H6UmFaCRicKE0jBfi8wFW4vdfCpWy4ED2S8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643797;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Jx68HaXnTQ3MAgaM5RvdO15uVSwNNY0Tvanif6pxowE=;
	b=cNKJVtBMXU4MUwTeNeTFMfk2WwdcMemgj9HizFlx5/H6cufN9IkyoAbQYkB5iIwaV+6N
	 8RJiuhETOZH0W5luJtKg6IKC5aocY8oBWFu5LiBcKhcKBmfhjs04i/97IBl1eazi0XhoT
	 NcyFlSC29y/cjPBWC3L7S+bVxDZokhMUNwb7JqWM2cFp82VNR1p9Z5fdyc+tvQmE36WXY
	 t29gXXK89ImxRDGsELF3jK1nZ0xA6x0OkR9dNEsSDnJjrApGCYSfeAXcRK1QymbgAMjjQ
	 GsY+zvdTZah2/bKFdPNcbEByXRCcKhW0WT5CqUtuwq/N6pP9yOJSts/LUzBNq8eqvpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRhsPEXd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3145A60A261B;
	Wed, 30 Dec 2026 15:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRhsPEXd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5105C1F000E7;
	Wed, 30 Dec 2026 15:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643797;
	bh=Jx68HaXnTQ3MAgaM5RvdO15uVSwNNY0Tvanif6pxowE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jRhsPEXdilUd2hehEixJthxTHW4ru6KzLyd2oEV45X11yyLSkOGInOAb3JJtKlsaU
	 sNxBu8Xs1AL7dsnWkeP9/vM9p09f0Hf5CnxXiRAXDWuyxu505AnNP7SLdPvVBmVwtk
	 Z0EWH2HbN9hwg/7nTOIA1XFSgRUtiHXsoVfSQhFNfe8MADTnrQjN1/QQKRb8Z4pfPA
	 SZUENWGRd2enLLbAIGgQwLieu0RPrkdCtp2SiF3Hg7eSRffsgcqZGiMILxvyGToOTk
	 e+ew8qC4Wr/uuD9kF0mfU9IcXzH0UvUZOlfhRBUTR0wRbuH60q9B3hVZsoe9BJCmZw
	 yaAD2YJjSO/Wg==
Subject: Re: [PATCH net v3 08/10] selftests: net: sctp: test an expired
 message that was only partly sent
From: netdev-bot+sashiko@kernel.org
To: austin.linux@gmail.com
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, zhangminghui01@kylinos.cn
Date: Wed, 30 Dec 2026 15:16:35 +0000
Message-ID: <179864379590.2435140.16084196037953728471@kernel.org>
In-Reply-To: <20261226231437.304988-9-austin.linux@gmail.com>
References: <20261226231437.304988-9-austin.linux@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The unsent_tail_rtxq and unsent_tail_rtxq_data cases can
  report PASS without running the path they are named for.
- [Medium] unsent_tail_prio and unsent_tail_prio_data can report
  KSFT_FAIL on a correct kernel.
- [Low] The commit message misdescribes two test behaviours.
- [Low] The unsent_tail_prio and unsent_tail_prio_data checks are too
  loose to verify the PRIO accounting they are described as covering.
- [Low] Three comments in tools/testing/selftests/net/sctp_ifwdtsn.c do
  not match the cases this patch adds.
- [Low] reset_stream_1() in tools/testing/selftests/net/sctp_ifwdtsn.c
  declares '__u32 buf[4]' and writes the request through a cast 'struct…
- [Low] hold_empty() in tools/testing/selftests/net/sctp_ifwdtsn.c
  returns false both when the client address is still in the nft set and…

--

selftests: net: sctp: test an expired message that was only partly sent

This commit adds unsent_tail cases to the sctp_ifwdtsn selftest, where a
PR-SCTP message is abandoned after only its first fragments were sent, by
lifetime expiry, priority pruning, T3-rtx, or expiry on the retransmit queue.
It also adds reset_skip cases, which check that a stream or association reset
clears the receiver's memory of a skipped unordered message.

> unsent_tail_long and unsent_tail_long_data do the same with a 4.5 MB
> message, more fragments than the receiver's TSN map holds.  Building
> the message takes a while, so these run with a longer lifetime and
> round trip, and an RTO above the round trip so that the SACK, not
> T3-rtx, finds the message expired.  The cases skip if the message
> expires before any of it is sent and nothing else failed.

[ ... ]

> Also add reset_skip_streams, reset_skip_cli and reset_skip_srv, for the
> receiver's memory of skipped messages.  nft drops an unordered message
> on stream 1 so that it expires and a FORWARD TSN skips it.

[Severity: Low]
This isn't a bug, but could these two parts of the commit message be adjusted
to match the code?

The reset_skip message has no lifetime, so it doesn't expire. main() sends it
with the retransmission limit policy, and send_msg() sets pr_value to 1:

	send_msg(cfd, 1, true, small, t->small_len, SCTP_PR_SCTP_RTX);

The skip for a message that expires before any of it is sent is described only
for the unsent_tail_long cases. In main() it applies to every unsent_tail case
except the prio ones, including unsent_tail and unsent_tail_data with their
30 ms lifetime:

	if (!sent && unsent == frags && !frags_sent &&
	    t->unsent_tail != TAIL_PRIO) {

> diff --git a/tools/testing/selftests/net/sctp_ifwdtsn.c b/tools/testing/selftests/net/sctp_ifwdtsn.c
> index 23ae508d8523c..bb9a01d8fc1f7 100644
> --- a/tools/testing/selftests/net/sctp_ifwdtsn.c
> +++ b/tools/testing/selftests/net/sctp_ifwdtsn.c

[ ... ]

> +static void reset_stream_1(int fd)
> +{
> +	__u32 buf[4] = {};	/* room for the request and one stream */
> +	struct sctp_reset_streams *srs = (void *)buf;
> +	long long end = deadline();
> +
> +	srs->srs_flags = SCTP_STREAM_RESET_OUTGOING;
> +	srs->srs_number_streams = 1;
> +	srs->srs_stream_list[0] = 1;

[Severity: Low]
Do these stores in reset_stream_1() break the strict aliasing rules?

buf[] is declared as an array of __u32, but srs_flags, srs_number_streams and
srs_stream_list[0] are uint16_t members written through the cast pointer.

The net selftests Makefile builds this helper with -O2 and without
-fno-strict-aliasing:

	CFLAGS += -Wall -Wl,--no-as-needed -O2 -g

No actual miscompilation was observed. Would a union of the struct and a
suitably sized byte array, or allocated storage, work here instead?

[ ... ]

> +static bool hold_empty(void)
> +{
> +	FILE *f = popen("nft list set ip sctp_test hold", "r");
> +	bool found = false;
> +	char line[256];
> +
> +	if (!f)
> +		return false;
> +	while (fgets(line, sizeof(line), f))
> +		if (strstr(line, CLI_ADDR))
> +			found = true;
> +	return !pclose(f) && !found;
> +}

[Severity: Low]
Should hold_empty() distinguish a failed query from a set that still holds the
client address?

It returns false if popen() fails or nft exits non-zero, and also if CLI_ADDR
is found. In the unsent_tail_t3 cases, main() treats all of these the same way:

	if (t->unsent_tail == TAIL_T3 && !hold_empty()) {
		printf("client: nft dropped no FORWARD TSN\n");
		skip = true;
	}

If the other checks pass, a failed nft query is then reported as KSFT_SKIP
with the wrong reason. Failures in release_hold() and set_delay() return
KSFT_FAIL. Could a failed query here do the same?

[ ... ]

> @@ -556,10 +801,39 @@ int main(int argc, char **argv)
>  		       sizeof(t->pd_point), "SCTP_PARTIAL_DELIVERY_POINT");
>  		subscribe(lfd, SCTP_PARTIAL_DELIVERY_EVENT);
>  	}
> +	if (t->unsent_tail) {
> +		/* One SACK for the first flight, so that none of it is still
> +		 * in flight when the message is abandoned.
> +		 */

[Severity: Low]
This isn't a bug, but is this comment right for all of the unsent_tail cases?

The block in main() also runs for the prio and t3 cases, where the message is
abandoned while its first flight is still in flight. The later comments in
main() say so.

Two other comments in sctp_ifwdtsn.c also look out of date with the new cases.

The file header describes big as reliable, but the unsent_tail_prio cases send
it with SCTP_PR_SCTP_PRIO:

	 *   big:    64KB on stream 0, reliable, fragmented into ~66 I-DATA chunks

The reset field in struct test is documented as an association reset after
big, but reset_skip_streams sets it for a stream-only reset and never sends
big:

	bool reset;		/* SSN/TSN association reset after big */

[ ... ]

> @@ -626,20 +923,96 @@ int main(int argc, char **argv)

[ ... ]

> +		if (t->unsent_tail == TAIL_PRIO) {
> +			/* big doesn't fit in the send buffer with small, so
> +			 * it prunes small while the first flight is in
> +			 * flight. That flight arrives and is acked, and the
> +			 * rest of small is never sent.
> +			 */
> +			policy = SCTP_PR_SCTP_PRIO;
> +			send_msg(cfd, 1, false, small, t->small_len, policy);
> +			send_msg(cfd, 0, false, big, BIG_LEN, policy);

[Severity: Medium]
Can unsent_tail_prio and unsent_tail_prio_data fail on a correct kernel if the
process is delayed between these two send_msg() calls in main()?

The second send has to run before the SACK for small's first flight comes
back, about 110 ms later (50 ms netem delay each way plus the 10 ms delayed
SACK). Nothing seems to enforce or detect that.

If the delay is longer than that:

  - The first flight is 5 fragments, with an initial cwnd of 4380.
  - The SACK makes sctp_transport_raise_cwnd() add one path MTU, giving 5880.
  - 6 more fragments go out, so 11 are sent and 9 are unsent.
  - big then prunes small, and sctp_prsctp_prune_sent() counts 9 unsent.

That fails the later check, which needs at least 10:

	abandoned_unsent(cfd, policy) < UNSENT_LEN / MAXSEG / 2

After a longer stall, small can be fully sent and acked before big is sent.
Nothing is pruned then, and wait_abandoned_policy() times out.

Both outcomes return KSFT_FAIL. Could the test sample ordered_chunks_sent() or
the elapsed time around the two sends, and return KSFT_SKIP if the window was
missed?

[ ... ]

> +		if (t->unsent_tail == TAIL_RTXQ) {
> +			/* T3-rtx moved the first flight to the retransmit
> +			 * queue and resent one packet of it. The rest
> +			 * expires there, and this send, before any SACK,
> +			 * finds it expired when it flushes that queue.
> +			 */
> +			left = start + UNSENT_RTXQ_FLUSH - now_ms();
> +			if (left > 0)
> +				usleep(left * 1000);
> +			frags_sent = ordered_chunks_sent(cfd) - frags_sent;
> +			send_msg(cfd, 0, false, WARMUP, sizeof(WARMUP), 0);
> +		}
> +		if (!wait_abandoned_policy(cfd, 1, policy, true)) {
> +			printf("client: message was not abandoned\n");
> +			return KSFT_FAIL;
> +		}

[Severity: Medium]
Can unsent_tail_rtxq and unsent_tail_rtxq_data pass without the message ever
expiring on the retransmit queue?

These cases are meant to reach the sctp_outq_abandon_unsent() call in
__sctp_outq_flush_rtx(). The ordering in main() depends only on elapsed time:

	~200 ms  T3-rtx
	 280 ms  lifetime runs out
	 380 ms  this send flushes the retransmit queue
	~510 ms  first SACK

If T3-rtx runs more than about 80 ms late, sctp_retransmit_mark() finds the
message expired and abandons it.

If this process is delayed by more than about 130 ms, the SACK is handled
first, and sctp_outq_sack()->sctp_check_transmitted() abandons it.

Both of those functions also call sctp_outq_abandon_unsent(), so the markers,
the event counts and frags_sent all still match. wait_abandoned_policy()
accepts abandonment from any of these paths.

The TAIL_T3 cases use hold_empty() to turn a missed scenario into a skip.
Could TAIL_RTXQ have a similar check? For example, just before the second
WARMUP the TTL abandoned counters should still be zero and sas_rtxchunks
nonzero, and the message should be abandoned just after it.

[ ... ]

> +		if (t->unsent_tail == TAIL_PRIO &&
> +		    abandoned_unsent(cfd, policy) < UNSENT_LEN / MAXSEG / 2) {
> +			printf("client: %llu unsent fragments counted as pruned\n",
> +			       abandoned_unsent(cfd, policy));
> +			return KSFT_FAIL;
> +		}

[Severity: Low]
Would this check in main() catch a miscount in the PRIO statistics?

It accepts any value of at least 10 out of 20 fragments. The later check of
the SCTP_SEND_FAILED events exempts TAIL_PRIO from the sent count comparison:

	} else if (!sent || !unsent || sent + unsent != frags ||
		   (t->unsent_tail != TAIL_PRIO && sent != frags_sent)) {

With 5 fragments sent and 15 unsent, a counter of 14 would still pass, and so
would events reporting 6 sent and 14 unsent.

sctp_prsctp_prune_sent() adds the exact number of unsent fragments to
abandoned_unsent[PRIO], and sctp_datamsg_destroy() classifies the same
fragments by chunk->sent_count.

Could the test compare the PRIO unsent counter with the number of
SCTP_DATA_UNSENT events?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226231437.304988-1-austin.linux%40gmail.com
