Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477123;
	b=io0IfBvoGdomvogcVtogHywDh1k7xJh6HnEdyj8o4Q9KfaAaebgr/lg4NB0iZVzsVzzm
	 ZeHHotRGgShLlHwHxRAj44ahVUgbnBHHF8Y+iwJ9bu3p3qGEhBhz9f6p7RLWk8t6uX1V1
	 VFFZJ9nOfr2yvD40tLRpZsvQ2Z2aHe0MY+x2nJC4PztE3c+b1EbMgpn4FN2F5XiBCTwdU
	 8fWRag0edZVcsw2kccM0+bqcwI6+7pOpYR15RvhwAeQi/ZsU1xNRJraejbVEvCVx8ihZ9
	 YHCNDWwlKmhh1kiIcqXhAdnTX+nfvBc8rKIU5DcHu1Yt/O6v7ngDqBojCI+xwoLhuzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477123;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=MMUJkb1BcxNaTgHHL8cqt+HyGHFO4lLDTik5NLjmdHE=;
	b=OoYp1AAaSN+oRZ6zDcv0l5dlxHfqp2jfpauOx7Hu0PcPhuGH3IRcs4qrZbHCHXz5/8y3
	 Oovg1lqvMoLADXhQhHa7x9WXWL8rszL8aAFlDguWfPONBlJRcE7wbaBu4Pt5y+zl06J54
	 KOKH1JNL6lr1AXftuyROC0HHfT1Z5pgDXXdrfdJAl00leQJHfBp1Esz3sR08yxIfBgJox
	 KuCB4i62kyg1ASyQW81ZkvTaAggZvHZa1Yfpf+fC7l7c50xbzUdeOYKOVPJS4yX3ItMRy
	 xlGza08ybNsMeV2Pc9d/Z0E2pGsrAyC5UMR62/8K4C56BEUP2vIv1qcP1JRXiyL+M8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mh3dqgPW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0304606A32D;
	Thu, 17 Dec 2026 03:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mh3dqgPW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1A591F00936;
	Thu, 17 Dec 2026 03:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477123;
	bh=MMUJkb1BcxNaTgHHL8cqt+HyGHFO4lLDTik5NLjmdHE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Mh3dqgPWzKXEvCcIFX1i4ygOEuGeBGBhhVmchdFn+ujLTSlZBclDQ0bPZelGU7p33
	 s2Hkm+o0i3ECDtqkDpZ/ZBC3Aivm0GhNdi26KVBy3MTI6EUiadP9iD9FOz1+ckq4u/
	 HNkGClXG+0ShFCKL8uBv5yu4mx4fT+fAYsQDge7EKKO/wOi93CUpuoXzAWVYmy6ln2
	 ifppIqSy866eCy6JiPKxdYT0LbpFp2F8gvhhLbsNjermQFU/9MVBCrf8jIPZmMdre2
	 63k8050w9MVGEreddbUwiPIF57JZhCSGeowSkqZKzZUGYW2a1HeBt7ZqehTfuPfHtg
	 yIVgB73XAn/nA==
Subject: Re: [PATCH net 3/9] sctp: drop late fragments of skipped messages
From: netdev-bot+sashiko@kernel.org
To: austin.linux@gmail.com
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 03:12:02 +0000
Message-ID: <179747712225.3147.6651419231626138390@kernel.org>
In-Reply-To: <20261213211121.1036527-4-austin.linux@gmail.com>
References: <20261213211121.1036527-4-austin.linux@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch is titled "drop late fragments of skipped messages",
  but it does nothing for late fragments of skipped UNORDERED messages…
- [Medium] On DATA (non-I-DATA) associations, the new drop path only
  handles fragments of the skipped ordered message that arrive AFTER the…

--

sctp: drop late fragments of skipped messages

This patch records the last message each FORWARD TSN skipped on each
inbound stream. It also adds a skipped_data() hook so that sctp_eat_data()
can report and drop late fragments of that message, instead of aborting
the association or queueing them. The skip state is cleared on stream and
association reset.

Closes: https://lore.kernel.org/all/20261026052706.187296-1-tim.budding@gmail.com/

> diff --git a/net/sctp/stream_interleave.c b/net/sctp/stream_interleave.c
> index b0e3baa803693..190615f766742 100644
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

[Severity: Medium]

The subject says "drop late fragments of skipped messages", but unordered
DATA chunks return false here, and sctp_validate_data() returns true for
them. Does a late MIDDLE or LAST fragment of an abandoned unordered DATA
message still get queued in ulpq->reasm?

It would go through sctp_ulpq_tail_data()->sctp_ulpq_reasm()->
sctp_ulpq_store_reasm(). Its FIRST fragment is at or below ftsn, so it can
never be reassembled.

Once its TSN is marked and the cumulative TSN moves past it,
sctp_ulpq_renege_list() will not free it:

	/* Don't renege below the Cumulative TSN ACK Point. */
	if (TSN_lte(tsn, sctp_tsnmap_get_ctsn(tsnmap)))
		break;

sctp_ulpq_reasm_flushtsn() only frees it once a later FORWARD TSN has an
ftsn at or above its TSN.

While the fragment sits at the head of reasm, it holds receive window and
rmem. sctp_ulpq_retrieve_first() also returns NULL on it:

		case SCTP_DATA_MIDDLE_FRAG:
			if (!first_frag)
				return NULL;

Wouldn't that block partial delivery for the whole association until such
a FORWARD TSN arrives?

The patch leaves this behaviour as it was. The commit message describes
the same harm for unordered I-DATA ("sits in the reassembly queue holding
receive window"), but it only lists the ordered DATA, ordered I-DATA and
unordered I-DATA cases. It doesn't say that unordered DATA is left out.

An RFC 3758 FORWARD TSN has no per-stream entry for unordered messages,
because sctp_generate_fwdtsn() skips SCTP_DATA_UNORDERED chunks. So the
per-stream skip_mid approach can't cover this case.

Later patches in the series don't seem to cover it either. At the end of
the series, sctp_ulpq_pd_can_start() returns true for an unordered head
entry, but sctp_ulpq_retrieve_first() still returns NULL.

Could the commit message state that unordered DATA is not handled, and
explain why?

[ ... ]

> diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
> index 93823eebd727b..b3f9bf3d4c02c 100644
> --- a/net/sctp/ulpqueue.c
> +++ b/net/sctp/ulpqueue.c
> @@ -948,6 +948,8 @@ void sctp_ulpq_skip(struct sctp_ulpq *ulpq, __u16 sid, __u16 ssn)
>  
>  	/* Mark that we are no longer expecting this SSN or lower. */
>  	sctp_ssn_skip(stream, in, sid, ssn);
> +	sctp_stream_in(stream, sid)->skip_mid = ssn;
> +	sctp_stream_in(stream, sid)->skip_valid = 1;

[Severity: Medium]

On DATA associations this records the skip but does not touch ulpq->reasm.
For I-DATA, sctp_intl_skip() flushes the skipped message by MID with
sctp_intl_reasm_flush_mid().

The only DATA reasm cleanup on a FORWARD TSN is
sctp_report_fwdtsn()->sctp_ulpq_reasm_flushtsn(). It stops at the first
TSN above ftsn:

		if (TSN_lte(tsn, fwd_tsn)) {
			__skb_unlink(pos, &ulpq->reasm);
			sctp_ulpevent_free(event);
		} else
			break;

What happens to fragments of the skipped SSN that arrived before the
FORWARD TSN, with TSNs above ftsn?

For example, say SSN 5 on stream 0 occupies TSNs 10-20:

  TSNs 17 and 18 arrive early and are queued in reasm.
  A FORWARD TSN with ftsn=14 skips SSN 5, so 17 and 18 stay queued.
  Late TSNs 15, 16, 19 and 20 arrive. sctp_skipped_data() matches each
  one, and sctp_eat_data() adds SCTP_CMD_REPORT_TSN for it.
  The cumulative TSN then advances to 20, past 17 and 18.

The sender sees everything acked, so it has no reason to send another
FORWARD TSN.

TSNs 17 and 18 are now at the head of reasm with TSN <= ctsn.
sctp_ulpq_renege_list() won't free them, and sctp_ulpq_retrieve_first()
returns NULL on the head MIDDLE fragment.

Can this leave receive window and rmem held, and block partial delivery
for the whole association until another FORWARD TSN happens to cover
those TSNs?

Before this patch, the same arrival order ended in a protocol violation
ABORT at the first late fragment. The new REPORT_TSN path is what moves
the cumulative TSN past the queued fragments.

With messages larger than rwnd, such as the 1 MB workload in the commit
message, the next message can't be partially delivered. On reliable
traffic no FORWARD TSN arrives, so the association would stall until
retransmission limits abort it.

The later patches in the series ("sctp: only abort the partial delivery a
FORWARD TSN skips" and "sctp: only start partial delivery when the
message can finish") don't add a flush by SSN to sctp_ulpq_skip().

Would it make sense for sctp_ulpq_skip() to flush ulpq->reasm by stream
and SSN, as sctp_intl_reasm_flush_mid() does for I-DATA?

>  
>  	/* Go find any other chunks that were waiting for
>  	 * ordering and deliver them if needed.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213211121.1036527-1-austin.linux%40gmail.com
