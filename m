Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643793;
	b=nrL1yMNMk/hhY9IIweWi4r6pwiHfkP8aduD5TLl/RLR2uti0aXs+L1TaWfVaX9Vi3GM4
	 FnRObk9tapEF/XFrg8fh+78Zi+LGBCSG3QOqXIHaBu2eGYfRLL9BAVeyqb4g1IEesO+qn
	 kpG3CvlMAWp9QCjG2lAcrQyLvHiTzeYwB0AjODtE9TOgtAGyOn4/ULjXY0MEQB1mQVSVP
	 Nbh7DB1HyBxFTDnruUn1NHWH/5llI0vzhov3D2Wci7JT6OfFeeyNKvX+OCMY6rDwyt0so
	 +5BWaMcacsAGZETTqzaLMSVaCba/Pkb/OMvZX7Du3CCCfSNtSnr9t/VXr9O79c95Iyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643793;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=o3ZauGBp9KABhEcOgGUkWwsJhx4rPi25B55UHtfuGV4=;
	b=S6ECxCZif0FictJSss9+TNFtU6R03q1Ck3cPbT0mkWlpnCUgcB7iNWF0Hp2vPfqUMKAj
	 WgQD1qE5VYxB03DWZBp19ZJHix2Ad39IVa/0F6x4wROuyfvzVDiwE7YLmx8OK4781Oz1F
	 doMJUfAOGd4KguGlcopbhQX9d7YKXnObuA/fAg+zs7xU52oyW5DkbV54Qfg0j8AaRsCwS
	 vwVPQPqEM6NYJCCNiPQ9obqKYm3S552CFdIBzdDV8jx25baCvuVDfr3b38nTa8LFKUAKH
	 wVEeFV3gUdmku+bO9lkVuW8zWcHHwhotfhoJRgg/cOStatgbrWdiOmEF3tfWQvfrWiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyHBIhKd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CCD606A6BE;
	Wed, 30 Dec 2026 15:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyHBIhKd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ED501F00936;
	Wed, 30 Dec 2026 15:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643792;
	bh=o3ZauGBp9KABhEcOgGUkWwsJhx4rPi25B55UHtfuGV4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FyHBIhKdF4MIlvemn+NLPaayQBsleVAYHJ6gvsyD8d31juWFqSi5woceUkwjewmA2
	 60V949ZpZmD8dafBh+P9qrrLO4HqgEub0HoB5E8BeST7vBG2irYGW4hfJVhm7dsHEB
	 qqYEQHfv0i44iUSEllzaYgne6r9UQMEnhn+mXHtQZ6cZcov59hHEAkEEnmIOxVg9UK
	 nTbRS4UYq+g6bywefQR4wVo7Iuq1knmYg4qoI6GIFwsIdPu+wle7dyCfZMVPjc14fA
	 bDHa4xZso3QCyfay+Bi0/a3E8EeovSB2On589OBopwSi8Gmg5iEFEKYw2ARw/8iyXZ
	 hzRm7wsn9RCSg==
Subject: Re: [PATCH net v3 05/10] sctp: only start partial delivery when the
 message can finish
From: netdev-bot+sashiko@kernel.org
To: austin.linux@gmail.com
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, zhangminghui01@kylinos.cn
Date: Wed, 30 Dec 2026 15:16:31 +0000
Message-ID: <179864379169.2435140.14282046592909428940@kernel.org>
In-Reply-To: <20261226231437.304988-6-austin.linux@gmail.com>
References: <20261226231437.304988-6-austin.linux@gmail.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The new sctp_ulpq_pd_can_start() gate in
  sctp_ulpq_retrieve_reassembled() declines to start partial delivery…
- [Low] The commit message says that once the head message becomes
  eligible, 'The next fragment starts it'.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but when an
  association fails during partial delivery with fragment interleave on,…

--

sctp: only start partial delivery when the message can finish

This commit adds sctp_ulpq_pd_can_start(), which allows partial delivery to
start only if the first TSN of the head message is at or below the cumulative
TSN and an ordered message is next on its stream. The check is used in both
sctp_ulpq_retrieve_reassembled() and sctp_ulpq_partial_delivery(). It is meant
to stop ordered messages being delivered ahead of a lower SSN, and to avoid
partial deliveries that can't finish.

> diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
> index 968d73725cce9..6ad23079f6547 100644
> --- a/net/sctp/ulpqueue.c
> +++ b/net/sctp/ulpqueue.c
> @@ -407,6 +407,22 @@ struct sctp_ulpevent *sctp_make_reassembled_event(struct net *net,
>  }
>  
>  
> +/* Partial delivery bypasses sctp_ulpq_order(), so an ordered message has to
> + * be next on its stream.  Nothing may be missing below it either, or partial
> + * delivery might never continue.
> + */
> +static bool sctp_ulpq_pd_can_start(struct sctp_ulpq *ulpq, struct sk_buff *first)
> +{
> +	struct sctp_association *asoc = ulpq->asoc;
> +	struct sctp_ulpevent *event = sctp_skb2event(first);
> +
> +	if (!TSN_lte(event->tsn, sctp_tsnmap_get_ctsn(&asoc->peer.tsn_map)))
> +		return false;
> +
> +	return (event->msg_flags & SCTP_DATA_UNORDERED) ||
> +	       event->ssn == sctp_ssn_peek(&asoc->stream, in, event->stream);
> +}
> +

[Severity: High]
This is a pre-existing issue, but can partial delivery start again while an
association is being torn down?

sctp_ulpq_clear_pd() in net/sctp/ulpqueue.c clears ulpq->pd_mode and then
drains the reassembly queue:

	ulpq->pd_mode = 0;
	...
	ret = sctp_pd_lobby_flush(sk, asoc);
	sctp_ulpq_reasm_drain(ulpq);
	return sctp_clear_pd(sk, asoc) | ret;

With fragment interleave on, if the queue head passes
sctp_ulpq_pd_can_start() and has pd_point contiguous bytes, the drain calls
sctp_ulpq_set_pd() again:

sctp_cmd_assoc_failed()
  sctp_ulpq_abort_pd()
    sctp_ulpq_clear_pd()
      sctp_ulpq_reasm_drain()
        sctp_ulpq_retrieve_reassembled()
          sctp_ulpq_set_pd()        <- sp->pd_mode goes from 1 to 2
      sctp_clear_pd()               <- sp->pd_mode drops only to 1

The SCTP_COMM_LOST notification then reaches sctp_ulpq_tail_event() with
ulpq->pd_mode set, so it is queued on sp->pd_lobby and not on the receive
queue.

sctp_association_free() calls sctp_ulpq_free(), which flushes the queues but
doesn't drop the sp->pd_mode count.

Does this leave the notification in pd_lobby, holding an association
reference and receive buffer charge, until the socket is closed? The
application would also not be told that the association was lost.

The new cumulative TSN check closes this for a conformant sender, but a
malformed peer looks able to trigger it still:

- a first fragment of at least pd_point bytes on stream 0 at TSN n starts
  partial delivery

- a first fragment of at least pd_point bytes on stream 1 at TSN n+1, with
  the next SSN, stays at the head of the reassembly queue

- the peer sends an ABORT chunk

This needs SCTP_FRAGMENT_INTERLEAVE and SCTP_PARTIAL_DELIVERY_POINT enabled
on the receiver, and a subscription to SCTP_ASSOC_CHANGE for the notification
to be held. The charge would add up across associations on a one-to-many
socket, and could eventually stop new data being accepted.

Could the failure path be prevented from starting partial delivery on an
association that is about to be deleted?

>  /* Helper function to check if an incoming chunk has filled up the last
>   * missing fragment in a SCTP datagram and return the corresponding event.
>   */
> @@ -497,6 +513,9 @@ static struct sctp_ulpevent *sctp_ulpq_retrieve_reassembled(struct sctp_ulpq *ul
>  		    atomic_read(&sctp_sk(asoc->base.sk)->pd_mode))
>  			goto done;
>  
> +		if (!sctp_ulpq_pd_can_start(ulpq, pd_first))
> +			goto done;
> +

[Severity: Medium]
When this check in sctp_ulpq_retrieve_reassembled() declines to start partial
delivery, what re-evaluates it once the cumulative TSN or the SSN advances?

For example, with SCTP_PARTIAL_DELIVERY_POINT set:

- TSN 10, an unfragmented message, is missing

- TSNs 11..k arrive, holding the first and middle fragments of message A with
  at least pd_point bytes, and the check returns false because 11 is above
  the cumulative TSN

- TSN 10 arrives and the cumulative TSN becomes k

The last step returns early from sctp_ulpq_reasm():

	if (SCTP_DATA_NOT_FRAG == (event->msg_flags & SCTP_DATA_FRAG_MASK)) {
		event->msg_flags |= MSG_EOR;
		return event;
	}

sctp_ulpq_order() then advances the SSN, and sctp_ulpq_tail_data() returns
without looking at the reassembly queue again. Message A is now eligible, but
isn't started.

Two other cases look similar:

- when the gap is filled by completing an earlier fragmented message,
  sctp_ulpq_retrieve_reassembled() takes the found path and returns only that
  message

- a FORWARD TSN moves the cumulative TSN in sctp_report_fwdtsn() and the SSN
  in sctp_handle_fwdtsn(), both in net/sctp/stream_interleave.c, without
  retrying the start

The data then waits for another fragment, or for receive window pressure to
call sctp_ulpq_partial_delivery(). If the peer submits a message in pieces
and waits for a response before sending the rest, can that wait be unbounded?
Before this patch, those bytes were handed up as soon as they were
contiguous.

The commit message says:

  "The next fragment starts it once that's true."

It doesn't mention that eligible data can be held for as long as the sender
pauses mid-message.

sctp_ulpq_renege() already calls sctp_ulpq_reasm_drain() after a complete
message is delivered. Would a similar re-check work here after the cumulative
TSN or SSN advances? If not, could the commit message state the limitation?

[Severity: Low]
Does the next fragment always start partial delivery, as the commit message
says, if the first fragment of a later message is already queued?

The queue walk earlier in sctp_ulpq_retrieve_reassembled() drops the head
candidate when it meets a later SCTP_DATA_FIRST_FRAG:

	if (skb_queue_is_first(&ulpq->reasm, pos)) {
	    pd_first = pos;
	    pd_last = pos;
	    pd_len = pos->len;
	} else {
	    pd_first = NULL;
	    pd_last = NULL;
	    pd_len = 0;
	}

For example, with the cumulative TSN at 9:

- TSN 11, a first fragment of at least pd_point bytes, is deferred because
  TSN 10 is missing

- TSN 14, the first fragment of another message, is queued

- TSN 10, unfragmented, arrives and doesn't look at the reassembly queue

- TSN 12, a middle fragment, arrives, and the walk sets pd_first at 11, then
  clears it at 14

The sctp_ulpq_pd_can_start() check and the pd_point comparison are then never
reached, although both new conditions hold for the head message. It is
delivered whole when TSN 13 arrives, or in part under receive window
pressure.

The pd_first reset was there before this patch, but deferring the start until
the gap closes makes it more likely that a later first fragment is queued by
then.

Could the walk keep the head candidate when it meets a later first fragment,
or could the commit message qualify the claim?

>  		cevent = sctp_skb2event(pd_first);
>  		pd_point = sctp_sk(asoc->base.sk)->pd_point;
>  		if (pd_point && pd_point <= pd_len) {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226231437.304988-1-austin.linux%40gmail.com
