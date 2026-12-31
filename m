Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712354;
	b=pCN004IDSlFyu3bUM8EjQKspAppUoQ09SzgJ7xOz4yYwzc1EnuVivsKwvTSfW8X8q/kC
	 BGRb4CyZzuJegtuCxf/NUt8zyAyGFaSa2/dp15AYF93qN4dXd9pToyHw7As8H/RyEGX4M
	 ZsTB7Kjpb3ZtfWInIZUD8c8d1rfFLLUlQwCJ8paSeu0cJzUbqonPkmKYcCiUfcCMhjnOj
	 IDJA7MhG8FbD6iPXeUI0Ef6peboFKAqQlrRqB0OQfayOeunOn2jBXwUBHHPdgUyn3MHNF
	 xOE8esug4HKK6OpaCBpIATg/JD6vqmyJhodZNTG9ERKCvA2hf81ah2I2OES/zCSabPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712354;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bYyjcjbLyjRaGg6DyJzNnbhooqk9xAorQmciyx1v+xU=;
	b=EiSp3qJrCFUoDpSNsfyGSXdzNRD7akCWru5arM5kl/FVQ8FX6CNsYC5BIOA+1IL6GS8j
	 Z/fZ5GWQ5TAjbReggYUoaPtv8TELnjFQGB9Ql2sFbCkWfnq1ieUCtCMRdoTGkWu+Ii418
	 12sVzIf1Fzo8Ue2O+f/btxB6ahXgNWKaVnuwQamBAK/edBffZmMthBTo95HJiqYy2mNvm
	 xOnRCrEd4SPnHxAkF3KXOjzGiKgUzNd5xRcgMVYKQnQCbQuQCQQi9J8NGrtMNivvTtstm
	 ZCPR4qEs3H3/ekt68CozUP3bUEpeQ5WZt0nsEAGNWgVpyj00eLJo+i0HXxcZVJFjl1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USyqxo6p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 888A8606A31F;
	Thu, 31 Dec 2026 10:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USyqxo6p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 857D11F000DA;
	Thu, 31 Dec 2026 10:19:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798712354;
	bh=bYyjcjbLyjRaGg6DyJzNnbhooqk9xAorQmciyx1v+xU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=USyqxo6plZjmCa0EwWEpRj2GVbPaVUuzNfY1/UWejEtqJYDWsPaK/VaUm7ZpP3xJA
	 g3yOxGrbae3/4NWzDmZv46Xy0bA6y7dJvNR6r/nVZp7PuTL7Bws46a23/guKbn7Q8n
	 qFoTcW3ZPZsliXZx2itGbx0JXO4N8yc1dMG9+QgnmQQHGBAn+M4LsIdZMQoZv1dUlT
	 4/Aq6a56Ets0VV0ZOjwMJJS3qBKQV5PFVUfWzPwJNXB3aVkt7LYqjt3hIIpUzdJlHn
	 A35ubqfGvL7LQVaiSvtSxJApfwEE+kp/9Pe5xPzB3qwDRPz2SNlf95b0HwcU4y6o90
	 MrZPVIEanNNjQ==
Subject: Re: [PATCH net 1/3] sctp: copy a fragment for reassembly before
 acknowledging it
From: netdev-bot+sashiko@kernel.org
To: valentin@devling.xyz
Cc: netdev@vger.kernel.org, linux-sctp@vger.kernel.org,
 marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, austin.linux@gmail.com
Date: Thu, 31 Dec 2026 10:19:13 +0000
Message-ID: <179871235307.2435140.13081784686069057053@kernel.org>
In-Reply-To: <20261228221204.3204097-2-valentin@devling.xyz>
References: <20261228221204.3204097-2-valentin@devling.xyz>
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

- [Medium] sctp_ulpevent_make_rcvmsg() (net/sctp/ulpevent.c:708-711) now
  calls skb_copy(chunk->skb) for every DATA/I-DATA chunk flagged…
- [Medium] sctp: eager skb_copy() on all MIDDLE_FRAG chunks during
  partial delivery

--

sctp: copy a fragment for reassembly before acknowledging it

This commit moves the skb copy needed for reassembly from
sctp_make_reassembled_event() to sctp_ulpevent_make_rcvmsg(), before the TSN
is marked as received. If the copy fails, the peer retransmits the fragment
instead of an acknowledged message being lost. The copy is made for first
fragments, and for middle fragments during partial delivery.

> diff --git a/net/sctp/ulpevent.c b/net/sctp/ulpevent.c
> index 8920ca92a0115..2bd1c5786796e 100644
> --- a/net/sctp/ulpevent.c
> +++ b/net/sctp/ulpevent.c

[ ... ]

> @@ -697,8 +699,18 @@ struct sctp_ulpevent *sctp_ulpevent_make_rcvmsg(struct sctp_association *asoc,
>  	if (rx_count >= sk->sk_rcvbuf || !sk_rmem_schedule(sk, skb, datalen))
>  		goto fail;
>  
> -	/* Clone the original skb, sharing the data.  */
> -	skb = skb_clone(chunk->skb, gfp);
> +	/* Clone the original skb, sharing the data.  Reassembly links others to
> +	 * a first fragment, and in partial delivery to a middle one: such a
> +	 * fragment needs a copy of its own.
> +	 */
> +	sin = SCTP_SI(&asoc->stream, ntohs(chunk->subh.data_hdr->stream));
> +	frag = chunk->chunk_hdr->flags & SCTP_DATA_FRAG_MASK;
> +	if (frag == SCTP_DATA_FIRST_FRAG ||
> +	    (frag == SCTP_DATA_MIDDLE_FRAG &&
> +	     (asoc->ulpq.pd_mode || sin->pd_mode || sin->pd_mode_uo)))
> +		skb = skb_copy(chunk->skb, gfp);
> +	else
> +		skb = skb_clone(chunk->skb, gfp);
>  	if (!skb)
>  		goto fail;
>  
> @@ -724,15 +736,15 @@ struct sctp_ulpevent *sctp_ulpevent_make_rcvmsg(struct sctp_association *asoc,

[Severity: Medium]
Does sctp_ulpevent_make_rcvmsg() need to copy every middle fragment that
arrives while partial delivery is active?

Only the fragment that becomes f_frag in sctp_make_reassembled_event()
needs an skb of its own, and that is just the head of a contiguous run:

net/sctp/ulpqueue.c:sctp_ulpq_retrieve_partial() {
	...
	case SCTP_DATA_MIDDLE_FRAG:
		if (!first_frag) {
			first_frag = pos;
			next_tsn = ctsn + 1;
			last_frag = pos;
		} else if (next_tsn == ctsn) {
			next_tsn++;
			last_frag = pos;
		} else
			goto done;
	...
}

The other fragments of the run only go on the frag_list, where a clone
was fine before this patch. If one fragment is lost during partial
delivery and M later ones queue up behind it, the run used to cost one
copy once the gap was filled. Now it costs M + 1 copies. Each of those
fragments also holds both its copy and the original chunk->skb, which
stays pinned through event->chunk until the data is read. The commit
message only mentions this extra memory for first fragments.

The condition also matches fragments outside the message being partially
delivered:

- For DATA, asoc->ulpq.pd_mode covers the whole association, so middle
  fragments of later messages are copied too, although they would
  normally be linked behind their own first fragment.

- For I-DATA, sin->pd_mode || sin->pd_mode_uo does not look at
  SCTP_DATA_UNORDERED, so unordered fragments are copied during ordered
  partial delivery and vice versa. The MID is not compared with sin->mid
  or sin->mid_uo either, so later messages on the same stream are copied
  as well.

This also takes away most of the benefit of the new pos check in
sctp_make_reassembled_event(). An in-order middle fragment delivered
alone has pos == NULL and no longer needs a copy there, but it has
already paid for one on receipt.

Could the copy be limited to the fragment that can actually head the
next partial delivery run? For I-DATA that looks like a match on
orderedness, MID and FSN against the sin state. For DATA, would a check
against the cumulative TSN work, or is there a case where a fragment
queued out of order can still end up as f_frag?

[ ... ]

>  	/* Initialize event with flags 0  and correct length
> -	 * Since this is a clone of the original skb, only account for
> -	 * the data of this chunk as other chunks will be accounted separately.
> +	 * Only account for the data of this chunk, as other chunks will be
> +	 * accounted separately.
>  	 */
>  	sctp_ulpevent_init(event, 0, skb->len + sizeof(struct sk_buff));

[Severity: Medium]
Can a remote peer use the new skb_copy() in sctp_ulpevent_make_rcvmsg() to
pin much more memory than sk_rcvbuf allows?

skb_copy() sizes its allocation from the whole packet buffer, not from this
chunk:

net/core/skbuff.c:skb_copy() {
	...
	size = skb_end_offset(skb) + skb->data_len;
	...
}

The later skb_trim() lowers skb->len but does not shrink that allocation.
rmem_len is then set from the trimmed length, and that is all the socket is
charged:

include/net/sctp/sctp.h:sctp_skb_set_owner_r() {
	...
	atomic_add(event->rmem_len, &sk->sk_rmem_alloc);
	...
	sk_mem_charge(sk, event->rmem_len);
}

Charging only this chunk's data makes sense for clones that share one
buffer. Does the reasoning in the updated comment still hold when the skb
has a private copy of the full packet?

For example, a peer with an established association could bundle many first
fragments with 1 byte of payload and consecutive TSNs into one large
IP-fragmented packet. sctp_inq_pop() walks these chunks inside the same skb,
so each one copies the full buffer again.

After the first accepted chunk, sctp_eat_data() skips the rwnd check for the
rest of the packet:

	if ((!chunk->data_accepted) && (!asoc->rwnd || asoc->rwnd_over ||
	    (datalen > asoc->rwnd + asoc->frag_point))) {

That leaves the rx_count >= sk->sk_rcvbuf test, which uses the under-charged
counter. With sk_rcvbuf at 212992 and a packet close to 64KB, roughly 900
such chunks would pass, holding about 60MB while about 210KB is charged. The
application can't drain these fragments by reading, since the messages are
incomplete.

The under-charging itself is older than this patch. The copy in
sctp_make_reassembled_event() was already charged the same way:

	new = skb_copy(f_frag, GFP_ATOMIC);

What changes here is that the copy is made on receipt of every first
fragment, which roughly doubles the worst case. The commit message mentions
"up to twice the memory of before", but not that the copies are charged at a
small fraction of their real size.

Would it work to copy only this chunk's bytes into a chunk-sized skb? The IP
headers are read through event->chunk, so they should not be needed in the
copy, and a smaller allocation is also more likely to succeed under memory
shortage. Alternatively, could the real size of the copy be charged?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228221204.3204097-1-valentin%40devling.xyz
