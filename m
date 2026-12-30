Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643790;
	b=kP9cC/MiL6k3E7THuMFRfwh8IVyK8H8qXj/sBdbBciBIe33RKeZl1OEfPL3GdPVFs0Oq
	 FAYMBn5zdHT7eZi667ajbshf7D8O/RDAeqaLf+ZtZgKOuCrYLSD28LHiwKobCzGsp/Wwd
	 SaYOups8UPJFsKv++91DRq3hO2eKQGTUzOgNY1eIqlBMOLb2Lv7oWv6qC318QVRcvETln
	 Ungu3sqg2iwTSsCUxNqkzsiWFwL85t2lo47wZiSU2cCKaEO5eEnQovs152SxyHPoB0wwr
	 3JQ+qBqVGMbukrouaUnxmKoyQSqqkJmvTVeu2VyoVQ3TRKBhHuVvU+4FM+TdRUfGvQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643790;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5kZE2qtOTkxVjOqKKVmX/j/GIiu0GaYqkukvdrPtbfc=;
	b=U/Sez5RSS6f9/AI3eclp4mVk3nDDzAkRQCJaVIoHG5VztGSIfBfo4py/fcHS65KHJjoY
	 VShVzr/e3Lso4xGbFDypPUPljCKoPR5N+Lb4cdtaSK8RcPw/ACZtSEMYo0O3gxHTbOe4k
	 39cI0yEOzB/7pjMTMvdk+qod4L8smdg6tcVvzX8og2LaGsJmiB8z0dl3/8hjsQonrw6Xt
	 tNKxoQ2QWyRWSowtj5Fn/Ltv2uYGa3NksHFwVJ5sa2wqzvk2b4saHO2oTBbZewnuawAhn
	 Nr2ZMydDCi3jS5WIIvdE/q+IkHNHtvYJnNOFvTzDtdJ7HWd5PqH7TS7FfTpkq29Xm+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRrdFNy4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A5D606A689;
	Wed, 30 Dec 2026 15:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRrdFNy4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50AA41F000D9;
	Wed, 30 Dec 2026 15:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643790;
	bh=5kZE2qtOTkxVjOqKKVmX/j/GIiu0GaYqkukvdrPtbfc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mRrdFNy44ioWIGdC5gMXeA3hUTM7qO0OFbXKKGNaGYqBayVk+9iSwfFB6A6fOx755
	 KhUKd/zegwK267iCXVOAUaZvkbPJ92KLUye3QE5+WfIUlj9Y7GKDfOUX1G4JlJlKBI
	 6JuUCXPgk9LMFje50+Pagx8lo1qUM4v0T2bddUO52KKDR2OLG01YMmsExW3LEYN5i0
	 VJqU4C0NlVFFDZiuPd/bxu2zarg1W+WRY7a6NOxfgfC6o6FhFxpC2cghYp0P/yw4o6
	 Rud/g1t4u8h3EstWMLGmZcL/gTwAuL215lOtv9HDUcMqUS2V8jrWhSfuAn8mCC/wXC
	 eq3c8Y6rHBKSQ==
Subject:
 Re: [PATCH net v3 03/10] sctp: drop late fragments of skipped messages
From: netdev-bot+sashiko@kernel.org
To: austin.linux@gmail.com
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, zhangminghui01@kylinos.cn
Date: Wed, 30 Dec 2026 15:16:28 +0000
Message-ID: <179864378887.2435140.673711916210500121@kernel.org>
In-Reply-To: <20261226231437.304988-4-austin.linux@gmail.com>
References: <20261226231437.304988-4-austin.linux@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 2 (1) · Medium: 3 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] A delayed duplicate FORWARD TSN from before a stream reset can
  reinstall the skip that the reset cleared, and a valid new message is…
- [High] sctp: O(M * N) softirq scan amplification in
  sctp_ulpq_reasm_flush_skipped()
- [Medium] Resolved later in this series; retained only because
  validation is required.
- [Medium] sctp: duplicate indirect call and genradix lookups in
  sctp_eat_data()
- [Medium] sctp: late skipped_data() check in sctp_eat_data() mishandles
  rwnd and PD
- [Low] The commit message overstates one failure.
- [Low] The remembered ordered skip never expires, so it becomes active
  again after the sequence number wraps.
- [Low] The new comment above sctp_ulpq_reasm_flush_skipped()
  (net/sctp/ulpqueue.c) says that once late fragments move the…
- [Low] Skipped fragments lose the immediate-SACK request.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch
  leaves it open and justifies that with an incorrect statement.

--

sctp: drop late fragments of skipped messages

This commit remembers the highest message a FORWARD TSN skipped on each
inbound stream, then acknowledges and drops late fragments of that message
instead of aborting the association or queueing them. It also frees ordered
DATA fragments of skipped messages that were already in the reassembly queue
above the new cumulative TSN. Stream and association resets clear the
remembered skips.

Closes: https://lore.kernel.org/all/20261026052706.187296-1-tim.budding@gmail.com/

> A fragment of a message the peer skipped can arrive after the FORWARD TSN
> if the network reorders them.  Its TSN is above the new cumulative TSN, so
> it isn't a duplicate.
>
> For an ordered message, its stream sequence is now below the next expected
> one, and the association is aborted with a protocol violation.  For an
> unordered I-DATA message, nothing checks at all.  The fragment sits in the
> reassembly queue holding receive window, or if it is the first one, starts
> a partial delivery which the next message on that stream gets merged into.

[Severity: Low]
This isn't a code bug, but can reordering alone cause the merge described in
the last sentence when the sender conforms?

sctp_generate_iftsn() names a message only in the branch that also moves the
advertised cumulative TSN to that chunk:

net/sctp/stream_interleave.c:sctp_generate_iftsn() {
	...
	asoc->adv_peer_ack_point = tsn;
	skip_pos = sctp_get_skip_pos(&ftsn_skip_arr[0], nskips,
				     sid, flags);
	...
}

So the new cumulative TSN covers at least one fragment of every named
message. The first fragment has the lowest TSN of its message, so it is
always covered, and sctp_eat_data() discards a late copy as a duplicate TSN.

The merge seems to need a peer that names a message without covering any of
its TSNs. With ordinary reordering, late middle or last fragments of an
unordered I-DATA message would only hold receive window.

Could the changelog state that condition?

[ ... ]

> diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
> index a8ec7f9753209..924f6633c3b1d 100644
> --- a/net/sctp/sm_statefuns.c
> +++ b/net/sctp/sm_statefuns.c
> @@ -6737,6 +6737,12 @@ static int sctp_eat_data(const struct sctp_association *asoc,
>  		return SCTP_IERROR_BAD_STREAM;
>  	}
>  
> +	/* A late fragment of a message the peer skipped: ack it, drop it. */
> +	if (asoc->stream.si->skipped_data(chunk)) {
> +		sctp_add_cmd_sf(commands, SCTP_CMD_REPORT_TSN, SCTP_U32(tsn));

[Severity: Medium]
Is this check too late in sctp_eat_data()? By this point the receive
window handling has already run as if the fragment were going to be
queued, although dropping it uses no receive window.

When the window is nearly or fully used up, a few things look wrong:

  - Unless the fragment is at ctsn + 1 with a gap in the map, the
    window check returns SCTP_IERROR_IGNORE_TSN before getting here.
    SCTP_CMD_REPORT_TSN is never queued, so the TSN stays
    unacknowledged until it is retransmitted or a later FORWARD TSN
    covers it.

  - If the fragment is at ctsn + 1 with a gap, SCTP_CMD_PART_DELIVER
    has been queued ahead of SCTP_CMD_REPORT_TSN. The commands run in
    order, so sctp_ulpq_partial_delivery() still sees the old
    cumulative TSN and can give up. Returning here also bypasses
    SCTP_CMD_RENEGE, which would have tried partial delivery again
    after the TSN was marked.

  - With I-DATA, asoc->ulpq.pd_mode is never set, so any skipped
    fragment with datalen >= asoc->rwnd queues SCTP_CMD_PART_DELIVER
    and can start a partial delivery that nothing needed.

  - chunk->data_accepted is already 1, so later DATA chunks bundled in
    the same packet bypass the window check even though nothing was
    accepted. The existing invalid stream path has this problem too.

The first two matter most, since closing the TSN gap is what lets a
receiver with a full window make progress.

Would it work to test for skipped data before the window checks? The
stream id would need its range check first, as the lookup in
skipped_data() relies on it, and the abort for DATA chunks without user
data should presumably still take precedence.

[Severity: Medium]
This isn't a correctness problem, but does every received chunk need a
second indirect call and stream lookup here?

sctp_eat_data() now calls si->skipped_data() right before
si->validate_data() for each DATA and I-DATA chunk, even when PR-SCTP
was not negotiated.

For an ordered chunk, sctp_skipped_data() or sctp_skipped_idata() does
a sctp_stream_in(), which is an out-of-line __genradix_ptr() call, and
almost always returns false. sctp_validate_data() or
sctp_validate_idata() then repeats the same lookup for the same sid.
Unordered I-DATA chunks needed no lookup here before, and now always
do one.

An ordered skip only matters once the SSN_lt() or MID_lt() check has
found an old sequence number. Could the two callbacks be folded into
one that looks up sin once, tests the ordered skip only in that case,
and returns whether to accept, drop or abort? The unordered I-DATA
check would still need its lookup, but could that be limited to
associations that negotiated PR-SCTP?

On a smaller note, sctp_skipped_data() and sctp_skipped_idata() already
have sin, so they could read sin->ssn and sin->mid instead of going
through sctp_ssn_peek() and sctp_mid_peek(). sctp_ulpq_skip() now also
looks up the same stream four times, where one cached sin would do.

[Severity: Medium]
At this commit, can this drop in sctp_eat_data() close a TSN gap without
anything re-running the reassembly queue?

The SCTP_CMD_REPORT_TSN handler in sctp_cmd_interpreter() only marks the TSN
map. With SCTP_PARTIAL_DELIVERY_POINT set, sctp_ulpq_retrieve_reassembled()
can start partial delivery of a message that sits above a gap. Its later
fragments are then only stored, because sctp_ulpq_reasm() has:

	ctsn = event->tsn;
	ctsnap = sctp_tsnmap_get_ctsn(&ulpq->asoc->peer.tsn_map);
	if (TSN_lte(ctsn, ctsnap))
		retval = sctp_ulpq_retrieve_partial(ulpq);

If the dropped fragment is the one that closes the gap, does the message stay
half delivered until another fragmented DATA chunk or a FORWARD TSN arrives?

This looks resolved later in the series by "sctp: only start partial delivery
when the message can finish", which adds sctp_ulpq_pd_can_start(). The
exposure would be limited to this intermediate commit, or to a backport of
this patch without the later one.

> +		return SCTP_IERROR_BAD_STREAM;

[Severity: Low]
Does returning SCTP_IERROR_BAD_STREAM here lose the immediate SACK request on
a skipped fragment?

In sctp_sf_eat_data_6_2() that result leaves the switch before the I-bit is
tested:

	case SCTP_IERROR_BAD_STREAM:
		SCTP_INC_STATS(net, SCTP_MIB_IN_DATA_CHUNK_DISCARDS);
		goto discard_noforce;
	...
	if (chunk->chunk_hdr->flags & SCTP_DATA_SACK_IMM)
		force = SCTP_FORCE();

SCTP_CMD_GEN_SACK is then queued with SCTP_NOFORCE(). If the fragment is the
last chunk in its packet, carries the I-bit and closes the last TSN gap,
sctp_gen_sack() can restart the delayed SACK timer instead of sending at
once.

Linux senders set the I-bit on the last fragment for SCTP_SACK_IMMEDIATELY
and SCTP_EOF, and on data sent in the shutdown-pending state.

> +	}
> +

[ ... ]

> diff --git a/net/sctp/stream.c b/net/sctp/stream.c
> index 1c71ab4cacfd0..f4369621eab69 100644
> --- a/net/sctp/stream.c
> +++ b/net/sctp/stream.c
> @@ -207,6 +207,13 @@ void sctp_stream_free(struct sctp_stream *stream)
>  	genradix_free(&stream->in);
>  }
>  
> +static void sctp_stream_in_reset(struct sctp_stream_in *sin)
> +{
> +	sin->mid = 0;
> +	sin->skip_valid = 0;
> +	sin->skip_valid_uo = 0;
> +}

[Severity: High]
Can a delayed duplicate FORWARD TSN from before the reset reinstall the skip
that sctp_stream_in_reset() just cleared?

sctp_sf_eat_fwd_tsn() and sctp_sf_eat_fwd_tsn_fast() reject only a negative
result from sctp_tsnmap_check():

	if (sctp_tsnmap_check(&asoc->peer.tsn_map, tsn) < 0)
		goto discard_noforce;

A cumulative TSN that is already behind the current one returns 1, so the
skip entries are still processed. With skip_valid_uo cleared by the reset,
sctp_intl_skip() then records the old MID unconditionally:

	if (!sin->skip_valid_uo || MID_lt(sin->skip_mid_uo, mid)) {
		sin->skip_mid_uo = mid;
		sin->skip_valid_uo = 1;
	}

The sequence would be:

  - the peer skips unordered MID n, and one copy of the I-FORWARD-TSN is
    delayed in the network. Duplicates are normal, as the sender generates
    one on every SACK while its advanced ack point is ahead
  - a stream reset succeeds, and the sender restarts mid_uo at 0
  - the delayed copy arrives and sets skip_mid_uo = n again
  - the sender reaches MID n with a new message

Does sctp_skipped_idata() then match that new message, so that sctp_eat_data()
acknowledges it and silently drops it? The check doesn't look at the fragment
flags, so whole messages would be affected as well as fragments.

Ordered streams seem to have a related case. A stale entry for SSN or MID 0
after the reset moves the expected sequence to 1 and sets skip_valid, so the
new message 0 is silently dropped where it previously caused an abort.

Would ignoring the skip entries of a FORWARD TSN whose cumulative TSN is not
ahead of the current one close this?

> +

[ ... ]

> diff --git a/net/sctp/stream_interleave.c b/net/sctp/stream_interleave.c
> index 1113b3455369b..762a8bdeecac9 100644
> --- a/net/sctp/stream_interleave.c
> +++ b/net/sctp/stream_interleave.c
> @@ -102,6 +102,29 @@ static bool sctp_validate_data(struct sctp_chunk *chunk)
>  	return !SSN_lt(ssn, sctp_ssn_peek(stream, in, sid));
>  }
>  
> +/* Is this a fragment of a message a FORWARD TSN skipped, reordered behind
> + * it?  Only the last skipped message per stream can still have fragments
> + * above the cumulative TSN, as messages on a stream are sent in order.
> + */
> +static bool sctp_skipped_data(struct sctp_chunk *chunk)
> +{
> +	struct sctp_stream *stream = &chunk->asoc->stream;
> +	struct sctp_stream_in *sin;
> +	__u16 sid, ssn;
> +
> +	if (chunk->chunk_hdr->type != SCTP_CID_DATA ||
> +	    chunk->chunk_hdr->flags & SCTP_DATA_UNORDERED)
> +		return false;

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
fragments of a skipped unordered DATA message still be stranded on
ulpq->reasm?

sctp_skipped_data() returns false for every unordered chunk, and
sctp_ulpq_reasm_flush_skipped() skips every unordered event.

For example, an unordered message uses TSNs 10-14 and a FORWARD TSN moves the
cumulative TSN to 12. Middle fragment 13 and last fragment 14 stay queued,
whether they arrive before or after the FORWARD TSN. Once they are acked,
only a later FORWARD TSN at or above their TSNs, or teardown of the queue,
removes them.

While fragment 13 is the queue head, sctp_ulpq_retrieve_first() gives up:

	case SCTP_DATA_MIDDLE_FRAG:
		if (!first_frag)
			return NULL;

and sctp_ulpq_retrieve_reassembled() never sets pd_first, because that needs
a first fragment at the head of the queue.

If a later message is larger than the remaining receive window, can it then
fill the window with no way to start partial delivery, so that the
association stops accepting data?

At this commit sctp_ulpq_retrieve_partial() can also hand such a fragment
over as part of an unrelated message in partial delivery. That part is closed
later in the series by "sctp: only start partial delivery when the message
can finish", but the stranded fragments and the blocked queue head remain at
the end of the series.

The changelog explains the exemption this way:

> An unordered DATA message isn't covered: a FORWARD TSN has no entry for
> it, so the receiver can't tell which message was skipped, and its late
> fragments are queued as before.

Is that accurate? Fragments of a DATA message have consecutive TSNs, so a
non-first fragment running contiguously from the new cumulative TSN + 1 must
belong to the message whose start was just skipped.

The RFC 3758 section 3.6 text quoted above sctp_ulpq_reasm_flushtsn() also
has no exemption for unordered data:

 * remove any partially reassembled message, which is still missing one
 * or more TSNs earlier than or equal to the new cumulative TSN point.

> +
> +	sid = sctp_chunk_stream_no(chunk);
> +	ssn = ntohs(chunk->subh.data_hdr->ssn);
> +	sin = sctp_stream_in(stream, sid);
> +
> +	/* SSNs wrap, so also make sure we're past it. */
> +	return sin->skip_valid && (__u16)sin->skip_mid == ssn &&
> +	       SSN_lt(ssn, sctp_ssn_peek(stream, in, sid));
> +}

[Severity: Low]
Should the ordered skip expire at some point? Normal delivery never clears
skip_valid, so it looks like the skip becomes active again after the sequence
number wraps.

For example, SSN 0 is skipped, then SSNs 1-65535 and a new SSN 0 are
delivered with no other skip or reset, and the next expected SSN is 1. If the
peer then sends a chunk with a fresh TSN that repeats the delivered SSN 0,
sctp_skipped_data() matches the old skip. The chunk is acknowledged and
dropped instead of returning SCTP_IERROR_PROTO_VIOLATION.

The ordered branch of sctp_skipped_idata() behaves the same way after a MID
wrap. Only the unordered branch has an explicit expiry.

A conforming peer never sends such a chunk, so no valid data is lost, but it
doesn't match this statement in the changelog:

> Anything else below the next expected
> sequence is still a protocol violation.

[ ... ]

> diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
> index 93823eebd727b..04c2c56fcd981 100644
> --- a/net/sctp/ulpqueue.c
> +++ b/net/sctp/ulpqueue.c
> @@ -932,10 +932,37 @@ static void sctp_ulpq_reap_ordered(struct sctp_ulpq *ulpq, __u16 sid)
>  	}
>  }
>  
> +/* Free the fragments of skipped ordered messages that arrived before the
> + * FORWARD TSN, above its cumulative TSN: those below the next expected SSN
> + * of their stream.  They can't be reassembled, and once their late
> + * fragments move the cumulative TSN past them, nothing else frees them.

[Severity: Low]
This isn't a runtime bug, but is "nothing else frees them" accurate in the
comment above sctp_ulpq_reasm_flush_skipped()?

sctp_report_fwdtsn() calls sctp_ulpq_reasm_flushtsn() for every accepted
FORWARD TSN, and that frees every entry at or below the new cumulative TSN,
whatever its stream or SSN:

	if (TSN_lte(tsn, fwd_tsn)) {
		__skb_unlink(pos, &ulpq->reasm);
		sctp_ulpevent_free(event);
	} else
		break;

So the fragments stay queued until a later FORWARD TSN covers them or the
queue is torn down. Would wording such as "nothing frees them until a later
FORWARD TSN" match the code better?

> + * The queue is sorted by TSN, so this walks all of it: call it once per
> + * FORWARD TSN, after sctp_ulpq_skip() for each of its entries, and only
> + * if one of them skipped something.
> + */

[ ... ]

> @@ -932,10 +932,37 @@ static void sctp_ulpq_reap_ordered(struct sctp_ulpq *ulpq, __u16 sid)
>  	}
>  }
>  
> +/* Free the fragments of skipped ordered messages that arrived before the
> + * FORWARD TSN, above its cumulative TSN: those below the next expected SSN
> + * of their stream.  They can't be reassembled, and once their late
> + * fragments move the cumulative TSN past them, nothing else frees them.
> + * The queue is sorted by TSN, so this walks all of it: call it once per
> + * FORWARD TSN, after sctp_ulpq_skip() for each of its entries, and only
> + * if one of them skipped something.
> + */
> +void sctp_ulpq_reasm_flush_skipped(struct sctp_ulpq *ulpq)
> +{
> +	struct sctp_stream *stream = &ulpq->asoc->stream;
> +	struct sk_buff *pos, *tmp;
> +
> +	skb_queue_walk_safe(&ulpq->reasm, pos, tmp) {
> +		struct sctp_ulpevent *event = sctp_skb2event(pos);
> +
> +		if (event->msg_flags & SCTP_DATA_UNORDERED ||
> +		    !SSN_lt(event->ssn,
> +			    sctp_ssn_peek(stream, in, event->stream)))
> +			continue;
> +
> +		__skb_unlink(pos, &ulpq->reasm);
> +		sctp_ulpevent_free(event);
> +	}
> +}
> +
>  /* Skip over an SSN. This is used during the processing of
> - * Forwared TSN chunk to skip over the abandoned ordered data
> + * Forward TSN chunk to skip over the abandoned ordered data.
> + * Returns whether the stream moved past it.
>   */
> -void sctp_ulpq_skip(struct sctp_ulpq *ulpq, __u16 sid, __u16 ssn)
> +bool sctp_ulpq_skip(struct sctp_ulpq *ulpq, __u16 sid, __u16 ssn)
>  {
>  	struct sctp_stream *stream;
>  

[Severity: High]
Can a remote peer use this full walk of ulpq->reasm to burn CPU in
softirq?

Before this patch, the reassembly queue part of FORWARD TSN handling
stopped at the first entry above the new cumulative TSN, in
sctp_ulpq_reasm_flushtsn(). sctp_ulpq_reasm_flush_skipped() visits
every entry, and does an out-of-line __genradix_ptr() lookup through
sctp_ssn_peek() for each ordered one.

The changelog says the walk is done once rather than for each entry,
but that is per FORWARD TSN chunk, and many of those fit in one
packet. The cumulative TSN doesn't have to advance either.
sctp_tsnmap_check() returns 1 for a TSN at or behind the current
point, and both sctp_sf_eat_fwd_tsn() and sctp_sf_eat_fwd_tsn_fast()
only reject negative values:

	if (sctp_tsnmap_check(&asoc->peer.tsn_map, tsn) < 0)
		goto discard_noforce;

For example:

  - the peer leaves a one TSN gap and queues N small middle fragments
    above it, say on stream 1 with the next expected SSN
  - it then bundles M 12-byte FORWARD TSN chunks per packet, each with
    the current cumulative TSN and one entry for stream 0, with an SSN
    one higher than the last
  - each chunk makes sctp_ulpq_skip() return true, so all N entries
    are walked and none are freed

sctp_assoc_bh_rcv() handles all the bundled chunks in one go, so a
packet costs M * N steps. With the default receive buffer that is
roughly 800 fragments and 120 chunks in a 1500 byte packet, or about
100k steps, and the peer can repeat it indefinitely. A larger receive
buffer allows up to about 4095 fragments.

Ignoring the skip entries when the cumulative TSN doesn't advance
would stop the indefinite repeat, but not the walk per bundled chunk.
Could the flush also be deferred to once per packet, or bounded in
some other way?

Nothing later in the series seems to change this.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226231437.304988-1-austin.linux%40gmail.com
