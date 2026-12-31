Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712355;
	b=rXR8yoec5hwTIGft/L3U9iONrvdreTw8DniUp4nTeVe9pQ/x+q1CtMID1YPtKKP5YMMB
	 xtJySt8zGpnhd+aQT5WOugYHyz2HrllkhZoFbUkk+esDwztqv9X5rY80gxiOd+Agagx6d
	 baIeNd1/+kRtfiYMjo/1V6Dec9w/hSViqiB7TN3z8AU8PlUab/yNtlec/IVy4/a2Fs7XA
	 kZL4xd0bqZ9Ghm4VyvlOPq2XZVyGPMMOjpvQk4UcAWtM1cY7xwy3RbFO+2yAGSyYVjYqU
	 a3rJkn49dHpQqJfqcGLo0bN7IE0htx2LtU1y5P5wQVAiV7ouvbrQFN02VwVaoPQKJYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712355;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+FPeRBy4mzr9TD3wpZZSnydhqJBygvXvRq9uQ+K9QMg=;
	b=eF7HW3Q1m+YZNsn5ENbNcbLJJMjubMbZ+JCkn/A8bvCY9+KycrS/8e2x9nmTTxFjdO8t
	 RMmR1tlhC1XDIs7bPB5/eXXtxmpNXzt1jj9Uo7d4Ily2KHoFDHVKchggn85H9meyT8GZ2
	 MbIRHauE1lNQddAVr8zU88CaDk/t+UuG2YcGWydL5gpCcicxw4LExOkhrG20VQQRgZBpF
	 /Az3A0aqDyUCdjx1CtXh7TNoBcx+3syrqJyNyCTbTUYmbqlVRHOsSLEu0n2EoDKIYDjW6
	 AZXFKGiA/Wglmzcb5UP77S4pq2PYfFeWWfK25JmcYR8f6OIFobHsrF+nkAW+aXV+ong==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqcOFA6W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77224606A68A;
	Thu, 31 Dec 2026 10:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqcOFA6W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B985A1F000DA;
	Thu, 31 Dec 2026 10:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798712355;
	bh=+FPeRBy4mzr9TD3wpZZSnydhqJBygvXvRq9uQ+K9QMg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SqcOFA6WgKZ8igy5AbUcNA751k/J8D160krpUlNeEFMNtW8S9DKSvktl1Hm4kkR2k
	 lFcNmgyYlS55tEM4NLdlUBs8qOzFEEACTshxDOzx6/PfdHXEig1ph4WZTBUAekV7Jr
	 3H1ZJGRm5WEXqeYPSFxPljFwnBDbpeRtwVScerHXcSeu20pUfg/AYvxC1whvrsp2WZ
	 M2EplxtIaFrYjE4zqt1zesN8Gokg2LldP+PZta1jEcg8VZ2IGUWaVDlxK2m1Oc8MR3
	 01sCaKvIGTJX+rp9r8bkIibsfR3u4MkOBUIAxYNurvV3InL05NnPSEe1DSNhfz5yNX
	 gNQuZVcWeWzmg==
Subject: Re: [PATCH net 2/3] sctp: do not queue a partial delivery event on a
 closed socket
From: netdev-bot+sashiko@kernel.org
To: valentin@devling.xyz
Cc: netdev@vger.kernel.org, linux-sctp@vger.kernel.org,
 marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, austin.linux@gmail.com
Date: Thu, 31 Dec 2026 10:19:14 +0000
Message-ID: <179871235435.2435140.11259258322690007043@kernel.org>
In-Reply-To: <20261228221204.3204097-3-valentin@devling.xyz>
References: <20261228221204.3204097-3-valentin@devling.xyz>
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

- [Low] The commit message says the event is suppressed only "on a closed
  socket", where "Nobody reads it".
- [Low] The comment above sctp_ulpq_abort_pd()
  (net/sctp/ulpqueue.c:1099-1101) still says "Notify the application if…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the comment in
  sctp_ulpevent_make_pdapi() (net/sctp/ulpevent.c:803-804) describes…

--

sctp: do not queue a partial delivery event on a closed socket

This commit stops the abort_pd() functions from queueing
SCTP_PARTIAL_DELIVERY_ABORTED when sk->sk_shutdown == SHUTDOWN_MASK. An
unread event holds a reference on the association, which in turn holds one on
the socket, so neither is freed and the port stays in use.

> When an association fails during partial delivery, the abort_pd()
> functions queue SCTP_PARTIAL_DELIVERY_ABORTED even on a closed socket.
> Nobody reads it. It holds a reference on the association, and that one on
> the socket, so neither is ever freed, and the port stays in use.

[ ... ]

> Do not queue it on a closed socket, like sctp_ulpq_tail_event() with the
> other events.

[Severity: Low]
Could the changelog mention that sockets which are shut down but still open
are affected too?

The condition added in sctp_ulpq_abort_pd() (net/sctp/ulpqueue.c) and
sctp_intl_stream_abort_pd() (net/sctp/stream_interleave.c) tests for
sk->sk_shutdown == SHUTDOWN_MASK. That is also true after
shutdown(fd, SHUT_RDWR), while the file descriptor remains open:

net/ipv4/af_inet.c:inet_shutdown() {
	...
	WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | how);
	...
}

In that state recvmsg() could still return the event before this patch,
because sctp_skb_recv_datagram() in net/sctp/socket.c dequeues before it
tests RCV_SHUTDOWN:

	skb = __skb_dequeue(&sk->sk_receive_queue);
	...
	if (skb)
		return skb;
	...
	if (sk->sk_shutdown & RCV_SHUTDOWN)
		break;

If the association fails during partial delivery after shutdown(SHUT_RDWR),
a subscriber to SCTP_PARTIAL_DELIVERY_EVENT no longer gets the abort
notification.

The new check matches how sctp_ulpq_tail_event() and sctp_enqueue_event()
drop other notifications, so the code itself is probably right and this is
mainly about the changelog wording.

> diff --git a/net/sctp/stream_interleave.c b/net/sctp/stream_interleave.c
> index 1113b3455369b..695d43379e999 100644
> --- a/net/sctp/stream_interleave.c
> +++ b/net/sctp/stream_interleave.c
> @@ -981,7 +981,8 @@ static void sctp_intl_stream_abort_pd(struct sctp_ulpq *ulpq, __u16 sid,
>  	struct sock *sk = ulpq->asoc->base.sk;
>  	struct sctp_ulpevent *ev = NULL;
>  
> -	if (!sctp_ulpevent_type_enabled(ulpq->asoc->subscribe,
> +	if (sk->sk_shutdown == SHUTDOWN_MASK ||
> +	    !sctp_ulpevent_type_enabled(ulpq->asoc->subscribe,
>  					SCTP_PARTIAL_DELIVERY_EVENT))
>  		return;
>  

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but is the
pdapi_flags comment in sctp_ulpevent_make_pdapi() stale?

sctp_intl_stream_abort_pd() passes its flags argument to
sctp_ulpevent_make_pdapi(), where the comment says the field is unused just
before it is assigned:

net/sctp/ulpevent.c:sctp_ulpevent_make_pdapi() {
	...
	 * pdapi_flags: 16 bits (unsigned integer)
	 *   Currently unused.
	 */
	pd->pdapi_type = SCTP_PARTIAL_DELIVERY_EVENT;
	pd->pdapi_flags = flags;
	...
}

With stream interleaving, sctp_intl_abort_pd() and sctp_intl_skip() pass 0x1
for unordered messages and 0 for ordered ones:

	sctp_intl_stream_abort_pd(ulpq, sid, mid, 0x1, gfp);

Userspace can therefore see a non-zero pdapi_flags in struct
sctp_pdapi_event.

> diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
> index 735c8bdc64517..01fba4a616fac 100644
> --- a/net/sctp/ulpqueue.c
> +++ b/net/sctp/ulpqueue.c
> @@ -1110,7 +1110,8 @@ void sctp_ulpq_abort_pd(struct sctp_ulpq *ulpq, gfp_t gfp)
>  
>  	sk = ulpq->asoc->base.sk;
>  	sp = sctp_sk(sk);
> -	if (sctp_ulpevent_type_enabled(ulpq->asoc->subscribe,
> +	if (sk->sk_shutdown != SHUTDOWN_MASK &&
> +	    sctp_ulpevent_type_enabled(ulpq->asoc->subscribe,
>  				       SCTP_PARTIAL_DELIVERY_EVENT))

[Severity: Low]
This isn't a runtime bug, but should the comment above sctp_ulpq_abort_pd()
in net/sctp/ulpqueue.c be updated for the new exception? It still says:

/* Notify the application if an association is aborted and in
 * partial delivery mode.  Send up any pending received messages.
 */

With this change the notification is skipped whenever sk->sk_shutdown ==
SHUTDOWN_MASK, including on a socket that is still open and readable after
shutdown(fd, SHUT_RDWR). The new check in sctp_intl_stream_abort_pd() in
net/sctp/stream_interleave.c has no comment about this either.

The equivalent check in sctp_ulpq_tail_event() is documented:

	/* If the socket is just going to throw this away, do not
	 * even try to deliver it.
	 */

Would a similar comment here be enough?

>  		ev = sctp_ulpevent_make_pdapi(ulpq->asoc,
>  					      SCTP_PARTIAL_DELIVERY_ABORTED,

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228221204.3204097-1-valentin%40devling.xyz
