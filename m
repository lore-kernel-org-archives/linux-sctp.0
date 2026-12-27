Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336080;
	b=ZqmNk0NEmY9bRc5MN2TTWFQisEBHAraYvLFAWPqk1tAcbUSKqtdEKbXgOHC6cOXxCTwC
	 eFFIultIVKhyP2TnMHqsOrY35rU8forgZYmAELA2ka38pr1nE3BYsOigWsvoKKVhE1km+
	 2Ij4ZIowSL7d7FZHTid9U5eQf0DoKMCtpVAGHxOcFys1BmrrvMgQzswMOZz3Q0Aj/RRcs
	 +3XRjfPQsUw512fR98PML44MPgZzBpQcac94R84FHRXFTc+cmfoCZBIQWFCUat4SjFedA
	 fAYCJ6N+YGaEXuFJ86gsNgn9eQHBQNCL8Zc9oVB0Akn+Tg5/HnBB9MeLWmmq70OBaiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336080;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Yn3NcfCDx0A8t76oqKumNJhCLSQMzqLZYYww0m6uTGU=;
	b=s7bLeYub4IWWXkEc0BtKGtInejaD/NcS00TXIEzW0KRc74pE8wRLvRZBgEzaxI3P4lAM
	 tP5xPQfjHEZmE6GkwM9Z+SBB87RQvKFOGwF94L3/QW1i4ecY2BMJpRYy5sMGKeRsSP45f
	 YYHKB2uVkyrFgPmIqi8WnJ0yWYasKA9GOq+YUvYev7ANatxDJLivWr7IA0p2wUm/FLTkl
	 RNVuVU2sLTDrbaNchduPml9zft7ButSV1ct/tvrx7vtSwQcbNd9EDO+pUXo7zHz2HHfuP
	 t6R8GMckq8/1tUTyIyb8geQhzvX+OB43S7shjhft/otyRCfj09ELxOxHnizSNoqeBVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZsf31oM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F29C6606A31A;
	Sun, 27 Dec 2026 01:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZsf31oM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFDFA1F000D9;
	Sun, 27 Dec 2026 01:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798336079;
	bh=Yn3NcfCDx0A8t76oqKumNJhCLSQMzqLZYYww0m6uTGU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fZsf31oM7wI4a95lJq3Sc+GmcDghEwyDc1iB6blMua5BHi3wS5LSFxIbsrxL7V9Zm
	 Ira6hNaBWvb25dEJLu+eygcp+9xkpSsd94iZNPEkcybOVo12Ozh78/cDUJjSLh7VYc
	 6OmNJ1sVOlDdrY4oJ8UkGnLui7zCxVQ5fZhcJq+3Akoowg0MS6ZU8weIFVbxkpxkwm
	 NlTp9wPI1ICXl8C5zc3Mb4P36zSHWLovorjRC6quPifixco9S6EnuJuRDaah9J70x7
	 /Ov3HzaTB1T/59k1/+p1zwXhR88rB/6pGFcb5x66VUESKKckkSfWwlt647Mst4T3Jg
	 Mp7t9nNwv+dMw==
Subject:
 Re: [PATCH net] sctp: wake all asoc waiters when the association is freed
From: netdev-bot+sashiko@kernel.org
To: zhenwenliang@google.com
Cc: linux-sctp@vger.kernel.org, netdev@vger.kernel.org,
 marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org
Date: Sun, 27 Dec 2026 01:47:58 +0000
Message-ID: <179833607844.179043.18280164425399343473@kernel.org>
In-Reply-To: <20261223012403.3843534-1-zhenwenliang@google.com>
References: <20261223012403.3843534-1-zhenwenliang@google.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 (1) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix does not cover a peer abort when the association is not
  freed.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but a sender
  blocked in sctp_wait_for_sndbuf() on a newly created association is…
- [Medium] This problem wasn't introduced by this patch, but
  sctp_wait_for_sndbuf() (net/sctp/socket.c:9353-9381) can consume an…
- [Low] This problem wasn't introduced by this patch, but the comment in
  sctp_cmd_new_state() (net/sctp/sm_sideeffect.c:895-899) no longer…

--

sctp: wake all asoc waiters when the association is freed

This commit adds a wake_up_interruptible_all() on asoc->wait in
sctp_association_free(), after base.dead is set. It is meant to release every
exclusive waiter in sctp_wait_for_sndbuf() and sctp_wait_for_connect() when
the association goes away, for example after a peer abort.

> diff --git a/net/sctp/associola.c b/net/sctp/associola.c
> index c5d520c8d799a..c87078bb00af2 100644
> --- a/net/sctp/associola.c
> +++ b/net/sctp/associola.c
> @@ -336,6 +336,13 @@ void sctp_association_free(struct sctp_association *asoc)
>  	 */
>  	asoc->base.dead = true;
>  
> +	/* Waiters in sctp_wait_for_sndbuf() and sctp_wait_for_connect()
> +	 * sleep exclusively on asoc->wait.  The asoc is no longer on
> +	 * ep->asocs, so sctp_write_space() will never reach them: wake
> +	 * them all so they see base.dead.
> +	 */
> +	wake_up_interruptible_all(&asoc->wait);

[Severity: High]
Can senders still be left asleep after a peer abort when the association is
not freed?

sctp_cmd_delete_tcb() returns before calling sctp_association_free() for a
non-temporary association on a TCP-style listening socket, so the new wake-all
is never reached:

net/sctp/sm_sideeffect.c:sctp_cmd_delete_tcb() {
	...
	if (sctp_style(sk, TCP) && sctp_sstate(sk, LISTENING) &&
	    (!asoc->temp) && (sk->sk_shutdown != SHUTDOWN_MASK))
		return;

	sctp_association_free(asoc);
}

On that path the only asoc->wait wakeups are the single exclusive ones from
sctp_cmd_new_state().

It looks reachable on a SOCK_STREAM socket with this sequence:

  1. start a non-blocking connect()
  2. several threads send until the send buffer is full and block in
     sctp_wait_for_sndbuf()
  3. another thread calls listen()
  4. the peer aborts

sctp_inet_listen() only rejects the socket if sock->state is not
SS_UNCONNECTED, and SCTP connect() does not update sock->state, so step 3 is
not refused.

An abort in the established state gives one wakeup. An abort in COOKIE_WAIT or
COOKIE_ECHOED gives two, so a third waiter is needed to see the hang there.
The remaining senders then sleep until a signal arrives, which is the symptom
described in the commit message.

Would a wake-all in sctp_cmd_new_state(), or before the early return, be
enough on its own? sctp_wait_for_sndbuf() has no exit for an association that
is closed but not dead:

	if (sk->sk_err || asoc->state >= SCTP_STATE_SHUTDOWN_PENDING)
		goto do_error;

SCTP_STATE_CLOSED is 0, and the first woken sender clears sk->sk_err through
sctp_error()->sock_error(), so later ones can go back to sleep.

Should the wait loop also treat this state as terminal?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can a
sender waiting on a newly created association miss all write space wakeups?

sctp_sendmsg_to_asoc() in net/sctp/socket.c waits for send buffer space before
it associates:

	if (sctp_wspace(asoc) <= 0 || !sk_wmem_schedule(sk, msg_len)) {
		timeo = sock_sndtimeo(sk, msg->msg_flags & MSG_DONTWAIT);
		err = sctp_wait_for_sndbuf(asoc, transport, &timeo, msg_len);
		...
	}

	if (sctp_state(asoc, CLOSED)) {
		err = sctp_primitive_ASSOCIATE(net, asoc, NULL);

The new association is only linked to ep->asocs later, when the associate
primitive runs SCTP_CMD_NEW_ASOC->sctp_endpoint_add_asoc().

With the default sndbuf_policy of 0, sctp_wake_up_waiters() and
sctp_write_space() walk only ep->asocs, so neither finds the new association.

For example, on a one-to-many (SOCK_SEQPACKET) socket:

  1. non-blocking sends to peer A fill the send buffer
  2. a blocking send to new peer B sleeps on B's asoc->wait
  3. A's data is acknowledged and the buffer drains

Does the send to B then stay blocked even though space is available? The
wake-all added here would not help, since B's association is not being freed.

[Severity: Medium]
This isn't a bug introduced by this patch, but can sctp_wait_for_sndbuf() in
net/sctp/socket.c consume an exclusive write space wakeup without using the
space or passing the wakeup on?

The timeout and signal checks come before the space check:

	if ((!*timeo_p) || (transport && transport->dead))
		goto do_nonblock;
	...
	if (signal_pending(current))
		goto do_interrupted;
	if ((int)msg_len <= sctp_wspace(asoc) &&
	    sk_wmem_schedule(sk, msg_len))
		break;

and the common exit path only calls finish_wait().

Suppose threads A and B both sleep here on the same association:

  1. sctp_wfree()->__sctp_write_space() wakes only A
  2. a signal arrives for A, or its timeout expires, before it rechecks
  3. A returns an error without waking B

If that was the last outstanding chunk and nobody else sends, would B stay
blocked with send buffer space available? The association is still alive in
this case, so the new wake-all does not run.

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but the
comment in sctp_cmd_new_state() in net/sctp/sm_sideeffect.c doesn't match its
code, or the new comment above:

	/* Wake up any processes waiting in the asoc's wait queue in
	 * sctp_wait_for_connect() or sctp_wait_for_sndbuf().
	 */
	if (waitqueue_active(&asoc->wait))
		wake_up_interruptible(&asoc->wait);

Both of those functions queue themselves with prepare_to_wait_exclusive(), so
this call wakes at most one of them.

The comments on sctp_write_space() in net/sctp/socket.c ("wake up all per
association waiters" and "Wake up the tasks in each wait queue") have the same
problem, because __sctp_write_space() also issues a single exclusive wakeup
per association.

Could the sctp_cmd_new_state() comment say that one waiter is woken, or should
that call become wake_up_interruptible_all()?

> +
>  	/* Dispose of any data lying around in the outqueue. */
>  	sctp_outq_free(&asoc->outqueue);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223012403.3843534-1-zhenwenliang%40google.com
