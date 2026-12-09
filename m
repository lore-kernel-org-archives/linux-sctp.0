Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831252;
	b=O+rlvXFBCiT/Ahi3WWpfZTQhm1+PI5B/mrPsxcPyJ5b/LPK1X2C+CBTWmMfqe7g1xkvR
	 emGgckNLGf5RWWlkcxR8XmZ/mEycflWn1eeBWM7USWnXBVMCLFv6POHlwiN4LJYC26dJ2
	 BqbRnL8IW1HPjcz+otduQo92ClysqlQ0PT1xf76+wekI9zBuyC5fwSng/XdQFjjaCM7BZ
	 tWcPtBknDHWs05s+hI9MqO58o19xSbBiPvYTU5ai+iJ0niGveTQsnh3/VxwLDr51Dku34
	 ttejH0+gfgmm6BJallLnNwX5STsbWl7gcSxnARtE+Yt8GDTurTGrR/bLqdcVukILVvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831252;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=S8bZIDDRx0Hbpv71bikyTXj2Fb3OUYl4YT6QlKbRvI0=;
	b=dm9lmASOhu+R6/lM22n4kw+6Lr7ofxA9ZvzeJjq0V3seaTCSazatoyTf9xHf14cwEFkN
	 LyLPXntfaZU7Js2NvqaVbPeUpM7+Wv8Nv3wHYl+snFGLSAf/CaZm+D+kNVUN7XVZ0TSa6
	 qXzLaYmS0unIMlBADpEnLsn10km9Y40HikYbuXtDb0LzFAAs2Q11kVlhZgcu28R5qevsg
	 on6U1PndbGV0vamuY7PCKCDIGHdirdqPAhnO9xwBNhFAFiW+2xNjQwV7biwWzbMgHdFsK
	 bDoqgiHgqOfWVspcgJmpG7j6Wnd1IRbuCXo1E9Gll8zF4sYAU9V+rk/3FpNBM7hnSOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nV06tC8T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F3E0606A31D;
	Wed,  9 Dec 2026 15:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nV06tC8T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92B861F0092B;
	Wed,  9 Dec 2026 15:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831252;
	bh=S8bZIDDRx0Hbpv71bikyTXj2Fb3OUYl4YT6QlKbRvI0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nV06tC8TVFvKUQygQbr+xIsoLAr09rBmlhCJ8rR2RcaiPe/PLyYr/FekXZCpK8Wwy
	 Fcp9TMvitkUXpnhp7canF1+UC78/MXsQac7xZg3jWWfaJMLgx3duvuXwAxe38yLQP7
	 XndXmONL4TXkl7ufp8Z4xRyqNR7qlyg+3AIJEvM3z0qnIAqXVVOeqLvkdqbF67uxAh
	 B5pT+6L7SYXZ85UHYqeb3U1hhnBDx8Dqz80uPmcp0UQnel/MTnz7bh+AGNprPL8JCZ
	 X4yS4kFmg8cOiyItkZ/BIgn0jGLkSZ2uVlef0zfDdRhgMC/2r/KKd+ual/jovz9k23
	 g+8A5Hv44VFLw==
Subject: Re: [PATCH net 1/2] sctp: copy only the error cause into a remote
 error notification
From: netdev-bot+sashiko@kernel.org
To: kq5y@proton.me
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 09 Dec 2026 15:47:31 +0000
Message-ID: <179683125107.3148.11485560670915267533@kernel.org>
In-Reply-To: <20261205144434.28458-1-kq5y@proton.me>
References: <20261205144434.28458-1-kq5y@proton.me>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] Userspace-visible change in recvmsg ancillary data for
  SCTP_REMOTE_ERROR notifications.

Pre-existing issues:
- [High] A remote peer can make the receiver queue one SCTP_REMOTE_ERROR
  notification skb per error cause in an ERROR chunk, with no limit…

--

sctp: copy only the error cause into a remote error notification

This patch changes sctp_ulpevent_make_remote_error(). The
SCTP_REMOTE_ERROR notification is now allocated with
sctp_ulpevent_new() at the size of the current error cause, and only
that cause is copied into it. Previously the code used skb_copy_expand()
on the remainder of the ERROR chunk and trimmed the result afterwards.

> diff --git a/net/sctp/ulpevent.c b/net/sctp/ulpevent.c
> index 8920ca92a0115..da899e8168d91 100644
> --- a/net/sctp/ulpevent.c
> +++ b/net/sctp/ulpevent.c
> @@ -389,27 +389,23 @@ sctp_ulpevent_make_remote_error(const struct sctp_association *asoc,
>  	/* Pull off the ERROR header.  */
>  	skb_pull(chunk->skb, sizeof(*ch));
>  
> -	/* Copy the skb to a new skb with room for us to prepend
> -	 * notification with.
> +	/* Copy only this cause into the notification, not the rest of the
> +	 * chunk.
>  	 */
> -	skb = skb_copy_expand(chunk->skb, sizeof(*sre), 0, gfp);
> -
> -	/* Pull off the rest of the cause TLV from the chunk.  */
> -	skb_pull(chunk->skb, elen);
> -	if (!skb)
> +	event = sctp_ulpevent_new(sizeof(*sre) + elen, MSG_NOTIFICATION, gfp);

[Severity: Low]

Does this change the ancillary data that recvmsg() returns for
SCTP_REMOTE_ERROR notifications?

The old skb came from skb_copy_expand(chunk->skb, ...). That goes
through skb_copy_header()->__copy_skb_header(), so the notification
kept the received packet's tstamp, mark and priority. The new skb comes
from alloc_skb() through sctp_ulpevent_new(), so all of these fields
start at zero.

Notifications have event->chunk == NULL, so sctp_recvmsg() hands the
notification skb itself to sock_recv_cmsgs():

net/sctp/socket.c:sctp_recvmsg() {
    ...
	if (event->chunk && event->chunk->head_skb)
		head_skb = event->chunk->head_skb;
	else
		head_skb = skb;
	sock_recv_cmsgs(msg, sk, head_skb);
    ...
}

So with SO_TIMESTAMP or SOF_TIMESTAMPING_RX_SOFTWARE set, the
application would now get the time recvmsg() ran instead of the ERROR
packet's arrival time. This is because __sock_recv_timestamp() uses the
current time when skb->tstamp is 0. SO_RCVMARK and SO_RCVPRIORITY would
now report 0.

The ABORT path in sctp_ulpevent_make_assoc_change() still uses
skb_copy_expand(chunk->skb, ...). After this patch, the two
notifications built from received chunks would no longer match here.
Many other notifications built with sctp_ulpevent_new() already lack
this metadata, so this may be acceptable.

Is the change intended? The commit message says the notifications were
"byte-identical". That is true for the payload. Since the patch is
tagged for stable, could the commit message also mention the metadata
change?

[Severity: High]

This is a pre-existing issue and was not introduced by this patch. Is
there anything that limits how many of these notification skbs a peer
can get queued?

sctp_cmd_process_operr() builds and enqueues one notification for each
cause:

net/sctp/sm_sideeffect.c:sctp_cmd_process_operr() {
	while (chunk->chunk_end > chunk->skb->data) {
		...
		ev = sctp_ulpevent_make_remote_error(asoc, chunk, 0,
						     GFP_ATOMIC);
		if (!ev)
			return;

		asoc->stream.si->enqueue_event(&asoc->ulpq, ev);
		...
}

A reassembled ERROR chunk of about 64KB can hold roughly 16K 4-byte
causes. Even with the smaller allocation here, each skb still costs a
few hundred bytes of truesize.

sctp_ulpevent_set_owner() charges each skb to sk_rmem_alloc. However,
neither sctp_ulpevent_make_remote_error() nor sctp_ulpq_tail_event()
checks that against sk_rcvbuf or calls sk_rmem_schedule().
sctp_ulpevent_make_rcvmsg() does both for DATA.

Suppose the application subscribes to SCTP_REMOTE_ERROR and does not
read from the socket. Could a remote peer then grow kernel memory
without limit by sending ERROR chunks like this?

A later patch in this series, "sctp: admit remote error notifications
like received data", appears to fix this. It checks rx_count against
sk_rcvbuf before allocating, calls sk_rmem_schedule() afterwards, and
keeps walking the causes when one is dropped.

> +	if (!event) {
> +		skb_pull(chunk->skb, elen);
>  		goto fail;
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205144434.28458-1-kq5y%40proton.me
