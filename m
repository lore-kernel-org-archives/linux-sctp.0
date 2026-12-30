Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643796;
	b=lQpHj7MboIIiB98wbNdWxHOzCXH4Jm3S+oIRbpUhu4sPt+rpVLQbTL0fNPOP15iTX+LT
	 V/UZmegF7RRWtaH2NdONyaB+49NTDEGDSbwIriRYpXoVAUfy9JGcjyh4d0kSGRgdUWFQu
	 pxu95CRCIDPoZVSknHiqdrptRoVNsB4T8Qjg1H+gZ12TrlDZqxWVLWG+ivhXkqp+FN6w0
	 ifXrpniTAwV+0IhSD15S13id1N74uQjZc2UWAGBGTdTBPX79CRdzIWEzQkT2q+aJjTFS5
	 3RBUOtZM/ofbTAAGpPBS8kXqzmuW0IYKgK+03SSrJI/PjtsHMwMUhCDLFQdgbrAen5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643796;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Sn+80vvUad+1bAJL36/VK4Do3GJW3vhMu644pvpqcmE=;
	b=OODtPLfcuLfJbquheNgdx1bQVj4qXNCz+MQCE6IgbPAbs9nEdFWkS19RceT4Z6GsXMRP
	 NPTCP9f0roG1YdB8nGtZJM9/Ek8l/lZpnRgOgsU//Zh9hN0VseB2azdoLcEK3u8EBdJeR
	 KEvyEY6RcEMeB/W6ZFH0Uj6RR3jcX9EOoz82wKoyKri/fEQL6WtiJHArOPGdFBbNxFKGS
	 tU7MW3omAHyfErSwCCfV/0FPrhC1r9+YIiar9DpDjCEDFhqGdgCiGRrEeTOyhAIGQ6gPj
	 b91gxu6T3oUpWRIQYsmDE6zHWdEiIrAYZlufGzJi3FL6mMpzNh2HSOtdlkr4CV3GojA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIKZueBZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BA4606A68E;
	Wed, 30 Dec 2026 15:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIKZueBZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D987F1F000D9;
	Wed, 30 Dec 2026 15:16:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643795;
	bh=Sn+80vvUad+1bAJL36/VK4Do3GJW3vhMu644pvpqcmE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TIKZueBZwJFoKLAKcNZsgvFZboHTDFxm8hr7ZedkDumT8ZrOVufVRoyLDaBMYrSVI
	 6EmAFAbH/5gQaizI259JjtphDzEP8yz8Q7Nj9pukAyuYFhEfmiChMeTgyi1BJMSwvV
	 XG33+rkORxSdb9n0CKCjKV8JhQHhNcpL3UziPIzMCgg6YoVjn3LLW6zvH9ut7skOP4
	 MV5GK9Uluzhk6G13vqL4jJXEhefX9mI1hn0ZHAEu4lBzB+hk/34xJKtcm4xubfRHAJ
	 E6vzisDS4u/VmGsz7Gja66xJ9fwesZVsrRwxdh2npT2DzU+u/v+6WVpcD06PCbOYvT
	 efFpMCgaWhDPQ==
Subject: Re: [PATCH net v3 07/10] sctp: only abort the partial delivery a
 FORWARD TSN skips
From: netdev-bot+sashiko@kernel.org
To: austin.linux@gmail.com
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, zhangminghui01@kylinos.cn
Date: Wed, 30 Dec 2026 15:16:34 +0000
Message-ID: <179864379443.2435140.261768249941430181@kernel.org>
In-Reply-To: <20261226231437.304988-8-austin.linux@gmail.com>
References: <20261226231437.304988-8-austin.linux@gmail.com>
X-sashiko-severity: High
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

Critical: 0 · High: 1 (2) · Medium: 2 (1) · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] A delayed or duplicated FORWARD TSN from before an SSN stream
  reset still aborts a live reliable message in partial delivery after…
- [Medium] The new sctp_ulpevent_is_whole() (net/sctp/ulpqueue.c:212-218)
  takes SCTP_DATA_FIRST_FRAG plus MSG_EOR as proof that the kernel…
- [Medium] sctp: sctp_ulpq_skip() aborts PD before advancing SSN or
  flushing reasm
- [Low] The commit message presents the sctp_ulpq_tail_event() change
  (net/sctp/ulpqueue.c:262-264) as needed because partial delivery can…
- [Low] The commit message lists two patches this one needs when
  backported, but omits "sctp: deliver the lobby first when partial…
- [Low] The new comment in sctp_ulpq_skip() (net/sctp/ulpqueue.c:1039),
  "Its next fragment may be above the ftsn, see sctp_report_fwdtsn()",…
- [Low] sctp: TSN antipode wraparound in sctp_report_fwdtsn() desyncs
  reasm and PD

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  sctp_ulpq_renege() can start a second partial delivery on an…
- [High] This problem wasn't introduced by this patch, but
  sctp_report_fwdtsn() (net/sctp/stream_interleave.c:1256-1264) flushes…
- [Medium] This problem wasn't introduced by this patch, but
  sctp_ulpq_abort_pd() (net/sctp/ulpqueue.c:1206-1208) always passes 0,…

--

sctp: only abort the partial delivery a FORWARD TSN skips

This commit makes sctp_report_fwdtsn() abort a partial delivery only when the
FORWARD TSN reaches the first fragment of the message being delivered, and
makes sctp_ulpq_skip() abort it when an ordered message is named by stream and
SSN. To do this, it records the identity of the message in partial delivery in
struct sctp_ulpq. Whole reassembled messages that show up during partial
delivery are now sent to the partial delivery lobby.

> Partial delivery can now go on while sctp_ulpq_skip() releases messages
> from the ordering lobby.  A whole message reassembled from fragments
> keeps the flags of its first fragment, so sctp_ulpq_tail_event() would
> put it on the receive queue as the end of the message in partial
> delivery.  Send it to the partial delivery lobby, like a message that
> wasn't fragmented.

[Severity: Low]
Is this misrouting only reachable now that partial delivery can continue
across sctp_ulpq_skip()? It looks like it could already happen in
net/sctp/ulpqueue.c with no FORWARD TSN involved:

sctp_ulpq_renege()
   sctp_ulpq_tail_data() returns 1 for an unfragmented chunk
   sctp_ulpq_reasm_drain()
      sctp_ulpq_retrieve_reassembled()
      sctp_ulpq_tail_event()

Nothing on that path checks ulpq->pd_mode. If a complete fragmented message is
parked in ulpq->reasm during partial delivery, it reaches
sctp_ulpq_tail_event() as SCTP_DATA_FIRST_FRAG with MSG_EOR set.

Before this patch, that message was appended to the receive queue as the end of
the partly delivered message, and it cleared partial delivery.

The new code handles this path correctly. Could the changelog mention that the
hunk also fixes this existing case?

> This needs "sctp: only start partial delivery when the message can
> finish", earlier in this series, and should be backported with it.

[ ... ]

> It also needs "sctp: end partial delivery when the association
> restarts": until then, a FORWARD TSN is what ends a partial delivery
> that a restart leaves behind.

[Severity: Low]
Should "sctp: deliver the lobby first when partial delivery ends", also
earlier in this series, be listed as a third prerequisite?

This patch makes sctp_ulpq_tail_event() send whole reassembled messages
released by sctp_ulpq_skip() to sp->pd_lobby while partial delivery continues.
Without the unlisted patch, sctp_ulpq_clear_pd() in net/sctp/ulpqueue.c drains
the reassembly queue before it flushes that lobby.

With fragment interleave on, a stable tree that has only the two listed
patches could then do this:

  - message A is in partial delivery
  - a FORWARD TSN releases reassembled message B1 on another stream, and B1
    goes to sp->pd_lobby
  - the next message on that stream, B2, completes and waits in ulpq->reasm
  - partial delivery ends, and the drain puts B2 on sk_receive_queue
  - the lobby flush then puts B1 behind B2

Would that deliver B2 before B1 on an ordered stream?

> diff --git a/net/sctp/stream_interleave.c b/net/sctp/stream_interleave.c
> index 762a8bdeecac9..b05ef8f894ed3 100644
> --- a/net/sctp/stream_interleave.c
> +++ b/net/sctp/stream_interleave.c
> @@ -1254,8 +1254,14 @@ static void sctp_report_fwdtsn(struct sctp_ulpq *ulpq, __u32 ftsn)
>  	sctp_tsnmap_skip(&ulpq->asoc->peer.tsn_map, ftsn);
>  	/* purge the fragmentation queue */
>  	sctp_ulpq_reasm_flushtsn(ulpq, ftsn);

[Severity: High]
This isn't a bug introduced by this patch, but can this flush in
sctp_report_fwdtsn() free complete messages that were already acked?

During partial delivery, sctp_ulpq_reasm() only calls
sctp_ulpq_retrieve_partial(), which returns NULL when the queue head is a
first fragment:

	case SCTP_DATA_FIRST_FRAG:
		if (!first_frag)
			return NULL;
		goto done;

A complete fragmented message behind the one in partial delivery therefore
stays in ulpq->reasm. For example:

  - message M, TSNs 10 to 12, is in partial delivery with all three fragments
    handed over, and the sender abandons it and frees the unsent rest
    without TSNs
  - reliable message M2 on another stream, TSNs 13 and 14, arrives, is acked,
    and waits in ulpq->reasm
  - TSN 15, a separate PR-SCTP message, is lost and abandoned, so a FORWARD
    TSN with a cumulative TSN of 15 is sent

sctp_ulpq_reasm_flushtsn() in net/sctp/ulpqueue.c frees everything at or below
15, including M2, without checking whether a message is complete. The drain in
sctp_ulpq_abort_pd()->sctp_ulpq_clear_pd() then finds nothing to deliver, and
the peer won't retransmit M2.

If M2 was ordered, does its stream then stall because the expected SSN never
advances? Could complete messages at or below ftsn be retrieved before the
flush?

> -	/* Abort any in progress partial delivery. */
> -	sctp_ulpq_abort_pd(ulpq, GFP_ATOMIC);
> +	/* Only if this skips the message in partial delivery.  ftsn only
> +	 * moves over TSNs that were acked or abandoned, and the fragments
> +	 * of a message have consecutive TSNs, so reaching its first one is
> +	 * enough: a sender may have freed the rest without TSNs.
> +	 * sctp_ulpq_skip() catches the message being named past ftsn.
> +	 */
> +	if (TSN_lte(ulpq->pd_first_tsn, ftsn))
> +		sctp_ulpq_abort_pd(ulpq, GFP_ATOMIC);
>  }

[Severity: Low]
What happens in sctp_report_fwdtsn() if a peer sends a FORWARD TSN
whose new cumulative TSN is exactly cumulative_tsn_ack_point +
0x80000000?

TSN_lte() is true at that distance, so sctp_tsnmap_check() returns 1
and the chunk is accepted as an old one. Then:

  - sctp_tsnmap_skip() returns early and leaves tsn_map unchanged
  - sctp_ulpq_reasm_flushtsn() treats every fragment queued above the
    cumulative TSN as covered by ftsn and frees it, while tsn_map
    still marks it as received, so a retransmission is dropped as a
    duplicate
  - if pd_first_tsn is below cumulative_tsn_ack_point, the new
    TSN_lte(ulpq->pd_first_tsn, ftsn) check is false and the abort is
    skipped

If any of the freed fragments belonged to the message in partial
delivery, that message can no longer finish, and ulpq->pd_mode stays
set. The bogus flush predates this patch, but the unconditional abort
used to end the partial delivery along with it.

A compliant peer never sends this value, and a peer can already hold
partial delivery open by withholding the last fragment, so the impact
is small. It would still be better not to flush the queue and keep the
partial delivery that depended on it.

Could this value be rejected before the flush, either in
sctp_tsnmap_check() or in its FORWARD TSN callers? Checking only
whether the cumulative TSN advanced doesn't look sufficient, because a
FORWARD TSN that stops at a fragment already handed over may not
advance it and still has to abort.

[ ... ]

> diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
> index 6ad23079f6547..143c9b6ed18c8 100644
> --- a/net/sctp/ulpqueue.c
> +++ b/net/sctp/ulpqueue.c
> @@ -179,6 +179,16 @@ static void sctp_ulpq_set_pd(struct sctp_ulpq *ulpq)
>  	ulpq->pd_mode = 1;
>  }
>  
> +/* Remember which message @event, the start of a partial delivery, is from. */
> +static void sctp_ulpq_pd_track(struct sctp_ulpq *ulpq,
> +			       struct sctp_ulpevent *event)
> +{
> +	ulpq->pd_first_tsn = event->tsn;
> +	ulpq->pd_sid = event->stream;
> +	ulpq->pd_ssn = event->ssn;
> +	ulpq->pd_unordered = !!(event->msg_flags & SCTP_DATA_UNORDERED);
> +}

[Severity: Medium]
This is a pre-existing issue, but could the values recorded here also be used
for the abort notification? sctp_ulpq_abort_pd() in net/sctp/ulpqueue.c always
passes zeros for the stream, sequence and flags:

	ev = sctp_ulpevent_make_pdapi(ulpq->asoc,
				      SCTP_PARTIAL_DELIVERY_ABORTED,
				      0, 0, 0, gfp);

The I-DATA counterpart, sctp_intl_stream_abort_pd() in
net/sctp/stream_interleave.c, passes the real ones:

	ev = sctp_ulpevent_make_pdapi(ulpq->asoc, SCTP_PARTIAL_DELIVERY_ABORTED,
				      sid, mid, flags, gfp);

When a partial delivery on plain DATA is aborted, an application subscribed to
SCTP_PARTIAL_DELIVERY_EVENT is told that stream 0, sequence 0 was aborted,
whichever message it was.

The event is built before sctp_ulpq_clear_pd() can overwrite the tracking
fields. Would passing pd_sid, pd_ssn and pd_unordered work here?

[ ... ]

> @@ -196,6 +206,17 @@ static int sctp_ulpq_clear_pd(struct sctp_ulpq *ulpq)
>  	return sctp_clear_pd(sk, asoc) | ret;
>  }
>  
> +/* A whole message: not fragmented, or reassembled from all its fragments,
> + * which keeps the flags of the first one.
> + */
> +static bool sctp_ulpevent_is_whole(const struct sctp_ulpevent *event)
> +{
> +	__u16 frag = event->msg_flags & SCTP_DATA_FRAG_MASK;
> +
> +	return frag == SCTP_DATA_NOT_FRAG ||
> +	       (frag == SCTP_DATA_FIRST_FRAG && event->msg_flags & MSG_EOR);
> +}

[Severity: Medium]
Can a peer set MSG_EOR on a first fragment itself and make
sctp_ulpevent_is_whole() return true for a message that isn't whole?

sctp_ulpevent_make_rcvmsg() in net/sctp/ulpevent.c copies the DATA chunk flags
byte from the wire without masking it:

	event->msg_flags |= chunk->chunk_hdr->flags;

MSG_EOR is 0x80, which is a reserved bit in that byte.

Suppose the receiver has SCTP_PARTIAL_DELIVERY_POINT set, and the peer sends a
first fragment with flags 0x82 followed by enough contiguous data to reach the
partial delivery point:

sctp_ulpq_retrieve_reassembled()
   sctp_ulpq_set_pd()
sctp_ulpq_tail_event()
   sctp_ulpevent_is_whole() returns true
   the opening piece goes to sp->pd_lobby, and partial delivery stays active

The later middle and last pieces go straight to sk_receive_queue, and the
lobby is only flushed when partial delivery ends. Does the application then
receive the rest of the message before its beginning?

The unmasked flags predate this patch, and such a message was already
mishandled, but the new check relies on only the kernel setting MSG_EOR. Would
masking the wire flags to the defined DATA bits in sctp_ulpevent_make_rcvmsg()
fix this?

[ ... ]

> @@ -522,8 +542,10 @@ static struct sctp_ulpevent *sctp_ulpq_retrieve_reassembled(struct sctp_ulpq *ul
>  			retval = sctp_make_reassembled_event(asoc->base.net,
>  							     &ulpq->reasm,
>  							     pd_first, pd_last);
> -			if (retval)
> +			if (retval) {
> +				sctp_ulpq_pd_track(ulpq, retval);
>  				sctp_ulpq_set_pd(ulpq);
> +			}

[Severity: High]
This isn't a bug introduced by this patch, but can
sctp_ulpq_retrieve_reassembled() start a second partial delivery on an
association that is already in one?

sctp_ulpq_renege() in net/sctp/ulpqueue.c drains the reassembly queue without
checking ulpq->pd_mode:

		else if (retval == 1)
			sctp_ulpq_reasm_drain(ulpq);

The only guard against nesting is skipped when frag_interleave is on:

		if (!sctp_sk(asoc->base.sk)->frag_interleave &&
		    atomic_read(&sctp_sk(asoc->base.sk)->pd_mode))
			goto done;

With SCTP_FRAGMENT_INTERLEAVE on and a small SCTP_PARTIAL_DELIVERY_POINT, a
peer could do this:

  - TSN n, an unordered first fragment, enters partial delivery
  - TSN n+1, another unordered first fragment of at least pd_point bytes,
    stays at the head of ulpq->reasm
  - the peer leaves a gap at n+2 and fills the receive window above it, and
    the application empties the receive queue
  - n+2 arrives as a whole unordered message, enough is reneged, and
    sctp_ulpq_renege() calls sctp_ulpq_reasm_drain()
  - the drain starts partial delivery on n+1

sctp_ulpq_set_pd() then increments sp->pd_mode a second time, but
ulpq->pd_mode is only a flag and is matched by one sctp_clear_pd(). Does the
socket-wide counter stay elevated for the life of the socket?

The new sctp_ulpq_pd_track() call also overwrites the tracked message. A
FORWARD TSN with a cumulative TSN of n then fails the TSN_lte() check in
sctp_report_fwdtsn(), so the abandoned message n is no longer aborted.

Would refusing to start partial delivery here when ulpq->pd_mode is already
set fix both?

[ ... ]

> @@ -1012,6 +1036,11 @@ bool sctp_ulpq_skip(struct sctp_ulpq *ulpq, __u16 sid, __u16 ssn)
>  	if (SSN_lt(ssn, sctp_ssn_peek(stream, in, sid)))
>  		return false;
>  
> +	/* Its next fragment may be above the ftsn, see sctp_report_fwdtsn(). */

[Severity: Low]
This isn't a runtime problem, but should this comment in sctp_ulpq_skip() say
"its first fragment" instead of "its next fragment"?

sctp_report_fwdtsn() runs first and already aborts once ftsn reaches the
message's first fragment, even if the next fragment is above ftsn. The case
left for sctp_ulpq_skip() is a message that is entirely above ftsn, which the
comment in sctp_report_fwdtsn() describes as "the message being named past
ftsn".

> +	if (ulpq->pd_mode && !ulpq->pd_unordered && ulpq->pd_sid == sid &&
> +	    !SSN_lt(ssn, ulpq->pd_ssn))
> +		sctp_ulpq_abort_pd(ulpq, GFP_ATOMIC);

[Severity: Medium]
Is it too early to abort at this point in sctp_ulpq_skip()?

sctp_ulpq_abort_pd() calls sctp_ulpq_clear_pd(), which drains
ulpq->reasm right away. That happens before sctp_ssn_skip() advances
this stream, before the remaining skip entries are applied, and before
sctp_handle_fwdtsn() calls sctp_ulpq_reasm_flush_skipped(). The drain
can therefore pick up messages that this same FORWARD TSN skips.

For example, with fragment interleave off:

  - stream 0, SSN 5 is in partial delivery, with pd_first_tsn 200
  - stream 1, SSN 10 is complete at TSNs 202 and 203 and waits in
    ulpq->reasm
  - a FORWARD TSN arrives with cumulative TSN 199 and skip entries
    (1, 10) and (0, 5)
  - the first entry moves the expected SSN of stream 1 to 11
  - the second entry aborts, and the drain reassembles (1, 10)
  - sctp_ulpq_order() sees 10 != 11 and stores it in ulpq->lobby

sctp_ulpq_reasm_flush_skipped() only looks at ulpq->reasm, so the
stale message stays in the lobby. sctp_ulpq_retrieve_ordered() then
stops at it every time. Doesn't that stall stream 1 for good and pin
the skbs queued behind it?

The order within sctp_ulpq_skip() looks like a problem too:

  - If the drain delivers a second message with the skipped SSN and
    reaps later SSNs from the lobby, sctp_ssn_skip() then moves the
    expected SSN backwards.
  - With fragment interleave on and a partial delivery point set,
    sctp_ulpq_retrieve_reassembled() can start a new partial delivery
    on the SSN that is about to be skipped. Its remaining fragments
    are then dropped as skipped, so nothing completes it and
    ulpq->pd_mode stays set.

The commit message says only a peer that breaks RFC 3758 names a
message the cumulative TSN doesn't reach, but a remote peer can still
send that, and the new check exists to handle it.

Moving sctp_ssn_skip() above the abort wouldn't fix the first example.
Could the abort wait until sctp_handle_fwdtsn() has applied all the
skip entries and flushed the skipped fragments? The abort in
sctp_report_fwdtsn() also drains before any skip entry is applied, so
should it be deferred in the same way?

[Severity: High]
Can a delayed or duplicated FORWARD TSN from before a stream reset still abort
a live reliable message through this check in sctp_ulpq_skip()?

sctp_stream_in_reset() in net/sctp/stream.c sets the expected SSN back to 0
and clears the skip history, but the TSN sequence carries on. An old FORWARD
TSN isn't discarded by sctp_sf_eat_fwd_tsn() in net/sctp/sm_statefuns.c
either, because sctp_tsnmap_check() returns 1 for an old TSN:

	if (sctp_tsnmap_check(&asoc->peer.tsn_map, tsn) < 0)
		goto discard_noforce;

That seems to allow this sequence:

  - the peer sends a FORWARD TSN with cumulative TSN T that names stream S and
    SSN s, and a copy is delayed in the network
  - the peer resets its outgoing stream S
  - a new reliable message on S, with SSN 0 and a first TSN above T, enters
    partial delivery
  - the old FORWARD TSN arrives

sctp_report_fwdtsn() correctly keeps the partial delivery, since pd_first_tsn
is above T. sctp_ulpq_skip() compares only the stream and SSN, so any stale s
from pd_ssn up to 32767 ahead of it passes both SSN_lt() checks, and the live
message is aborted.

sctp_ssn_skip() then moves the expected SSN to s + 1. Are the remaining
fragments of the live message dropped or rejected after that?

The commit message says that naming the message without the cumulative TSN
reaching it is something "which only a peer that breaks RFC 3758 sends".
Doesn't a compliant peer plus network delay or duplication also produce it?

The stale SSN skip itself predates this patch, so avoiding only the abort
wouldn't be enough. Could stale skip entries be ignored altogether, for
example by comparing the cumulative TSN of the FORWARD TSN with the TSN at
which the stream was last reset?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226231437.304988-1-austin.linux%40gmail.com
