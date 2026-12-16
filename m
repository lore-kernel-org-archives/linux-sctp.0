Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440916;
	b=hWDT7qTIB4mUAX/bM9RF0S8JB9L75k2ipy8naAo4UdizQYCs9LD3oxTWPqSzWxcfC875
	 k9Cv0b/vz+RQQNW/OOvveMRijroU70KuKTSred1RsgJi2Uso94+j7GqpKI7CnCtwjPZlR
	 iidzBZjC4XwN3E2N4ZViOQifXrLWv088Frfz+IW0H9OrhydQ5ISqL6GhY3zLusQ9nvaZu
	 6sHmAw2oKrqQd9Jf1jSr27hpPClU9336SpTatfxAZWEcGsycKgIdZRgzslOjK3VKWATdv
	 8W533g/EoWkKksD1s5Jmh1ENxRG5K6ysRODRyigZfnzN0d5glezQJzBcLt4I03hoPiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440916;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3DEeqB9WfWKvuRfLZjkMvO+N2uKWVRD02cP3jXCM1As=;
	b=iqmkUVApSv1fWSWUMtwHr/sIBQ/eXFZQUCKSAJJePkgjqZCw+3Oabz2Kw0OAxSreaJdT
	 hJaNCaNT5pQscqXlKnPJmLhFhWt0Tao/8cS/79ghRVFsI/MMuXLgjAhaIAScnMWNrdsP3
	 eVtPQqE/dHEmu61afHQCB9wEgspR7/o2Do6dNyy5BivjLE94jbxMKS8d1LZkYU7TpBFeQ
	 VlRgy+EFV9HmxfH75GMFAl63UpfaBig2ZRONP3GSLfdXNqlmX4EMkCRbx9gGgAlLJLj4J
	 h08YLf13KO93RsLs0MvuVX0xK7EGO7yeVh5Wwiu/KK5Nn5/Q96b5PbOgayPzxnL6Lng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Bf/Lvdr4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95461606A32D;
	Wed, 16 Dec 2026 17:08:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bf/Lvdr4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8D091F01562;
	Wed, 16 Dec 2026 17:08:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440916;
	bh=3DEeqB9WfWKvuRfLZjkMvO+N2uKWVRD02cP3jXCM1As=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Bf/Lvdr4nuVvsZyTkxkHczmA6dqZdtq3oTobnP9CS0IrTqryfAXXQKhpwn6snffkz
	 67+H/NuygJjMmv/3fm4YhIjPEkNJIERY2tnaGmZlPBflCY/Su9FJruscqsnpaaecXj
	 BkQVEJz3Y/nrdGPbBDBNJWAvvswthlQ6hgV+5h4eVK2/JsMsO8RrwEtDuxBDzPO1hy
	 ksy/LlqKbGqQ87g3EtiEHvdIFsMIWmkFVdLfve92tqmaH+TVcQVQApn//18gj12DpF
	 Rcebq3ehfFIn/x5IIPicV0oOgBH+rpV31d24zrGxPyGSsBV8xVekz4KhMsAaLEqmOh
	 eXK0hgwzUV+NA==
Subject: Re: [PATCH net v2] sctp: preserve active associations on send errors
From: netdev-bot+sashiko@kernel.org
To: ryosuke@ikotaslabs.com
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org
Date: Wed, 16 Dec 2026 17:08:35 +0000
Message-ID: <179744091517.3136.928088335280394872@kernel.org>
In-Reply-To: <20261215163547.1009512-1-ryosuke@ikotaslabs.com>
References: <20261215163547.1009512-1-ryosuke@ikotaslabs.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Regression: sctp_sendmsg() now leaks a newly created association
  when sctp_primitive_ASSOCIATE() fails with -ENOMEM.
- [Medium] The fix is incomplete, and the commit that lands does not say
  so.
- [Medium] sctp: sctp_sendmsg() frees registered asoc and underflows
  sk_ack_backlog
- [Low] The comment above sctp_association_hold() in sctp_sendmsg() says:
  'Hold it, and free it on error only if sk still owns it.' After this…

--

sctp: preserve active associations on send errors

This patch changes the error path in sctp_sendmsg() for a newly created
implicit association. It no longer frees the association unless it is
still owned by the socket, is not dead, and is still in CLOSED. The
previous -ESRCH exception is removed.

> diff --git a/net/sctp/socket.c b/net/sctp/socket.c
> index e97eb78e202f0..57e66edadd69a 100644
> --- a/net/sctp/socket.c
> +++ b/net/sctp/socket.c
> @@ -2093,7 +2093,8 @@ static int sctp_sendmsg(struct sock *sk, struct msghdr *msg, size_t msg_len)
>  	/* Send msg to the asoc */
>  	err = sctp_sendmsg_to_asoc(asoc, msg, msg_len, transport, sinfo);
>  	if (new) {
> -		if (err < 0 && err != -ESRCH && asoc->base.sk == sk)
> +		if (err < 0 && asoc->base.sk == sk && !asoc->base.dead &&
> +		    sctp_state(asoc, CLOSED))
>  			sctp_association_free(asoc);
>  		sctp_association_put(asoc);

[Severity: Medium]
Can this free an association that is already linked on ep->asocs, and
underflow sk->sk_ack_backlog?

Take a TCP-style socket with ep->intl_enable set. For an implicit
association, sctp_primitive_ASSOCIATE() runs SCTP_CMD_NEW_ASOC, which
calls sctp_endpoint_add_asoc(). The socket is still in SCTP_SS_CLOSED
at that point. The association is linked on ep->asocs, but
sk_acceptq_added() is not called. sctp_sendmsg_to_asoc() then sleeps in
sctp_wait_for_connect() with the socket lock dropped.

sender                             other thread
sctp_sendmsg_new_asoc()
sctp_primitive_ASSOCIATE()
  sctp_endpoint_add_asoc()
    sk_ack_backlog stays 0
sctp_wait_for_connect()
  release_sock(sk)
                                   listen(fd, n)
                                     sctp_listen_start()
                                     sk_state = SCTP_SS_LISTENING
peer ABORT or T1_INIT expiry
  sctp_cmd_init_failed()
    state = CLOSED
  sctp_cmd_delete_tcb()
    TCP style and LISTENING,
    returns without freeing
sk_err set, returns -ESRCH

sctp_inet_listen() only checks sock->state and that sk is CLOSED or
LISTENING. It does not refuse listen() while ep->asocs is non-empty.

The old err != -ESRCH check skipped the free here. With this patch,
base.sk == sk, !base.dead and sctp_state(asoc, CLOSED) all hold, so
sctp_association_free() is called. It finds the association on
ep->asocs. Because the socket is now TCP style and LISTENING, it does:

	if (sctp_style(sk, TCP) && sctp_sstate(sk, LISTENING))
		sk_acceptq_removed(sk);

sk_ack_backlog was never incremented for this association, so it wraps
from 0 to U32_MAX. After that, sk_acceptq_is_full() is always true, and
sctp_sf_do_5_1D_ce() aborts every later incoming association on this
listener.

The commit message treats "remains in CLOSED" as meaning the handshake
never started. That does not hold here, because the association left
CLOSED and was moved back by sctp_cmd_init_failed().

This needs intl_enable and a listen() racing the connect, so it is
narrow. It is still new behaviour that comes from dropping the -ESRCH
exception. Would it make sense to also require
list_empty(&asoc->asocs)? Then an association that has already gone
through SCTP_CMD_NEW_ASOC would be left to the normal accept() and
close() teardown paths.

[Severity: High]
Can this leak the new association when sctp_primitive_ASSOCIATE() fails
with -ENOMEM?

sctp_sf_do_prm_asoc() queues the state change before it builds the INIT:

net/sctp/sm_statefuns.c:sctp_sf_do_prm_asoc() {
    ...
	sctp_add_cmd_sf(commands, SCTP_CMD_NEW_STATE,
			SCTP_STATE(SCTP_STATE_COOKIE_WAIT));
    ...
	repl = sctp_make_init(asoc, &asoc->base.bind_addr, GFP_ATOMIC, 0);
	if (!repl)
		goto nomem;
    ...
}

On the nomem path, SCTP_CMD_NEW_ASOC, SCTP_CMD_TIMER_START(T1_INIT) and
SCTP_CMD_REPLY are never queued.

sctp_side_effects() runs sctp_cmd_interpreter() before it turns
SCTP_DISPOSITION_NOMEM into -ENOMEM. So asoc->state becomes COOKIE_WAIT,
but sctp_endpoint_add_asoc() is never called.

sctp_sendmsg_to_asoc() then returns -ENOMEM:

	if (sctp_state(asoc, CLOSED)) {
		err = sctp_primitive_ASSOCIATE(net, asoc, NULL);
		if (err)
			goto err;

Back in sctp_sendmsg(), err < 0, base.sk == sk and !base.dead all hold.
However, sctp_state(asoc, CLOSED) is now false. So
sctp_association_free() is skipped and sctp_association_put() only drops
the extra hold. The old err != -ESRCH check freed the association on
this path.

That would leave an association with these properties:

  - It is not on ep->asocs, so sctp_close() never finds or frees it.
  - Its transport is still hashed in the global transport rhashtable.
  - It still holds the socket and endpoint references taken when it was
    created. Those keep the socket, the endpoint, the netns reference and
    the bound port alive.

Later sends to the same daddr would find it through
sctp_endpoint_lookup_assoc(). Because the state is COOKIE_WAIT,
sctp_sendmsg_to_asoc() skips ASSOCIATE and sctp_primitive_SEND() queues
the data. No INIT is in flight and no T1 timer is running, so the
association never progresses or times out. The queued data stays charged
to the socket's send buffer.

sctp_make_init() returns NULL when the GFP_ATOMIC allocation fails. It
also returns NULL when the INIT would exceed SCTP_MAX_CHUNK_LEN, for
example with a very large bind address list.

The commit message says:

  "Once ASSOCIATE has started the handshake, even a lone send that
  fails with -EFAULT can now leave the association alive."

This failure path leaves CLOSED without starting the handshake. Should
the free condition also handle this case?

[Severity: Medium]
Does this still free a CLOSED association that another sender on the
same socket is waiting on?

sender A                           sender B
sctp_sendmsg_new_asoc()
sctp_wait_for_sndbuf()
  release_sock(sk)
                                   sctp_endpoint_lookup_assoc()
                                     finds asoc via transport hash
                                   sctp_wait_for_sndbuf()
                                     release_sock(sk)
-EAGAIN / -EINTR
state is still CLOSED
sctp_association_free()
                                   if (asoc->base.dead)
                                       goto do_dead;
                                   returns -ESRCH

Waiting in sctp_wait_for_sndbuf() does not change the state, so the new
check passes for A, and B's message is dropped.

Nothing in sctp_association_free() wakes asoc->wait. The association is
not on ep->asocs either, so sctp_write_space() cannot reach it. B could
sleep until its own timeout or a signal before it returns -ESRCH. B holds
its own reference, so this is not a memory safety issue. The old code
also freed the association in this case.

The commit message describes this race:

  "If the creating send times out, it still frees that association.
  Holding a reference does not prevent this."

The patch carries Fixes: and Cc: stable tags. The limitation is only
stated in the v2 notes below the --- line:

  "Two sends waiting for buffer space while the association is
  still CLOSED remain outside the scope of this fix."

git am drops those notes. Could this limitation be stated in the commit
message itself?

[Severity: Low]
This isn't a bug, but the comment above sctp_association_hold() earlier
in sctp_sendmsg() still says:

			/* sctp_sendmsg_to_asoc() may release the socket lock,
			 * and the new asoc can be peeled off meanwhile.  Hold
			 * it, and free it on error only if sk still owns it.
			 */

With this change, the free also requires !asoc->base.dead and
sctp_state(asoc, CLOSED). Should the comment be updated to match?

>  	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215163547.1009512-1-ryosuke%40ikotaslabs.com
