Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644347;
	b=dJccBb2mxw5FBdI60YpJ2lChRIJLSpeqfA9t1Jy4Q4ngQsmtCgxb2iPnhM24iMIHhfjX
	 JqB+PgBgjRjnFg/6MQPVswe/8kFccpv9Sd+nXuL2vtqukdUCagy5rJ5KpDU1uR/Qkhoik
	 HrlbzLMG2AW1GUeSlV3YiqCICEIbXuDNoIv2nyZxv1FA341vBFLiTaAvbwYQqjsrQ76QO
	 iegI8LHcgcFtiTysmKbcoyzILbnQf6/Bpvq46HB4O3BmSmBVB3JeDknOBN/0cuTeu4Fdi
	 MOyMlTGeuf8i2E9Rb1Q+MUHih1sjZd7oarpl2RU7SHpsY5liiKgXl4hqngdsoPJpEXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644347;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vBLnpa17uwe3I2FYIwbUA18vKeRfPU0G02zLk8kykQ0=;
	b=EQqFTkQ798k/SdWLgjp+SMDRG09dLDEbi8zy/UNKXwK+zjOpoV2+E1VJjyHx23CmxChU
	 9t8ya8aJr4NZQT9LAAKQCEyae3IEucNWNgb+pMMSuiY2u1eeFbxU8vHuOh4qDf+GqQfGU
	 OxN8g6x+b5tRue98hpJpSuBGUImh6ogM5o2KmPXBBxdrF9uMpuqzpwpcU8O1xJJyXoVfb
	 oTqGs16tXKwE6/7NycOnDXeXxDToSOt2NUViUx/EKL18wWCTr4DNYl/ZeJSFw71d31Nfk
	 +c5u2l9CS1Na2rxptiaBsoblW771EpVqLXp8Qk9aGU+Gq5VboS5f+L+5e8/2UYk9FtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y47QBIEx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2061606A31F;
	Wed, 30 Dec 2026 15:25:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y47QBIEx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85D3A1F000D9;
	Wed, 30 Dec 2026 15:25:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644347;
	bh=vBLnpa17uwe3I2FYIwbUA18vKeRfPU0G02zLk8kykQ0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Y47QBIExFbCFfC5Ga9BRtJvl2TnG90B7Vbg/tXFjDH02mBBh0ZP0/+heRR2FRId29
	 hswqRCnlxZmdb68xYRWbglMhKX+v+dRi71/sWNkrdVOfXzhw06Gq9ms+bRQbazdieB
	 nBf4vK8uhEAHumCFasR0MJ1Q/JdhXmdzzgpWLihIhCCoxokOFalTRK31GPWVpEb7JM
	 LTEYNc1onP1dHdyzRyAhmpSHei53CJKc5TsOfAqoFrVfn2iYskx5Gblwr64VN9kTJC
	 oIm7y5CS9fAKr82KBOF3tU86Tr7hV3DWIk09emF8BDysExZ/XmyJpNsKhyWrc1iPzd
	 qv08BSUpVhkyQ==
Subject: Re: [PATCH net 1/2] sctp: start shutdown on restart in
 SHUTDOWN-RECEIVED if closed
From: netdev-bot+sashiko@kernel.org
To: w453y.me@gmail.com
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, netdev@vger.kernel.org,
 linux-sctp@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, tahiliani@nitk.edu.in
Date: Wed, 30 Dec 2026 15:25:46 +0000
Message-ID: <179864434605.2435140.6438205901320207074@kernel.org>
In-Reply-To: <20261227172253.4105668-2-w453y.me@gmail.com>
References: <20261227172253.4105668-2-w453y.me@gmail.com>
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

Critical: 0 · High: 0 (2) · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new SHUTDOWN_RECEIVED condition in sctp_sf_do_dupcook_a()
  treats `sk_shutdown & SEND_SHUTDOWN` as proof that the socket "has…
- [Medium] In the new SHUTDOWN_RECEIVED branch, sctp_sf_do_dupcook_a()
  queues the COOKIE-ACK and then returns the result of…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the COOKIE-
  ECHO collision handler sctp_sf_do_dupcook_b() (action 'B') still moves…
- [High] This problem wasn't introduced by this patch, but when a peer
  restarts an association in SHUTDOWN_RECEIVED on a one-to-one socket…

--

sctp: start shutdown on restart in SHUTDOWN-RECEIVED if closed

This commit makes sctp_sf_do_dupcook_a() start the shutdown again when a peer
restarts an association in SHUTDOWN-RECEIVED state and the local socket has
been closed. Previously the association went back to ESTABLISHED on a closed
socket. The check uses sk_shutdown because the peer's SHUTDOWN can move the
socket to CLOSING even if it is still open.

> diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
> index a8ec7f9753209..5b60c96a895e8 100644
> --- a/net/sctp/sm_statefuns.c
> +++ b/net/sctp/sm_statefuns.c
> @@ -1984,13 +1984,16 @@ static enum sctp_disposition sctp_sf_do_dupcook_a(
>  		goto nomem_ev;
>  
>  	sctp_add_cmd_sf(commands, SCTP_CMD_EVENT_ULP, SCTP_ULPEVENT(ev));
> -	if ((sctp_state(asoc, SHUTDOWN_PENDING) ||
> -	     sctp_state(asoc, SHUTDOWN_SENT)) &&
> -	    (sctp_sstate(asoc->base.sk, CLOSING) ||
> -	     sock_flag(asoc->base.sk, SOCK_DEAD))) {
> +	if (((sctp_state(asoc, SHUTDOWN_PENDING) ||
> +	      sctp_state(asoc, SHUTDOWN_SENT)) &&
> +	     (sctp_sstate(asoc->base.sk, CLOSING) ||
> +	      sock_flag(asoc->base.sk, SOCK_DEAD))) ||
> +	    (sctp_state(asoc, SHUTDOWN_RECEIVED) &&
> +	     (asoc->base.sk->sk_shutdown & SEND_SHUTDOWN))) {

[Severity: Medium]
Can SEND_SHUTDOWN be set here on a socket that is still open and usable?

inet_shutdown() sets the flag before calling the protocol handler, including
in the case that returns -ENOTCONN:

net/ipv4/af_inet.c:inet_shutdown() {
	...
	case TCP_CLOSE:
		err = -ENOTCONN;
		...
		fallthrough;
	default:
		WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | how);
		if (sk->sk_prot->shutdown)
			sk->sk_prot->shutdown(sk, how);
	...
}

sctp_shutdown() then starts no SCTP shutdown for one-to-many or peeled-off
sockets, or for a one-to-one socket with no association yet:

net/sctp/socket.c:sctp_shutdown() {
	...
	if (!sctp_style(sk, TCP))
		return;

	ep = sctp_sk(sk)->ep;
	if (how & SEND_SHUTDOWN && !list_empty(&ep->asocs)) {
	...
}

Nothing in net/sctp appears to clear the flag, and neither __sctp_connect()
nor sctp_sendmsg() checks it, so the application can keep using the socket.

If the peer later sends SHUTDOWN while local data is unacknowledged, and then
restarts, would sctp_sf_do_dupcook_a() now shut down the restarted association
on a socket that was never closed? Before this patch it went back to
ESTABLISHED.

One narrower option might be to keep the CLOSING/SOCK_DEAD test for the other
socket styles and use SEND_SHUTDOWN only for TCP-style sockets. That would
still leave the case of shutdown() called before connect() on a one-to-one
socket.

>  		/* If the socket has been closed by user, don't
>  		 * transition to ESTABLISHED. Instead trigger SHUTDOWN
> -		 * bundled with COOKIE_ACK.
> +		 * bundled with COOKIE_ACK. In SHUTDOWN_RECEIVED state,
> +		 * CLOSING can be the peer's doing: check sk_shutdown.
>  		 */
>  		sctp_add_cmd_sf(commands, SCTP_CMD_REPLY, SCTP_CHUNK(repl));
>  		return sctp_sf_do_9_2_start_shutdown(net, ep, asoc,

[Severity: Medium]
What happens in SHUTDOWN_RECEIVED if the GFP_ATOMIC allocation in
sctp_make_shutdown() fails here?

net/sctp/sm_statefuns.c:sctp_sf_do_9_2_start_shutdown() {
	...
	reply = sctp_make_shutdown(asoc, arg);
	if (!reply)
		goto nomem;
	...
}

This returns SCTP_DISPOSITION_NOMEM before the T2/T5 timers, the new state or
the SHUTDOWN chunk are queued.

sctp_side_effects() runs the queued commands before it looks at the
disposition. The T3 stop, the outqueue purge and the COOKIE-ACK queued by
sctp_sf_do_dupcook_a() therefore still take effect.

The association then stays in SHUTDOWN_RECEIVED on a closed socket, and
nothing local seems able to move it forward:

  - no data is left to be acknowledged, so sctp_cmd_process_sack() does not
    raise the NO_PENDING_TSN event
  - T2 and T5 expiry and the SHUTDOWN primitive are ignored in this state
  - a repeated COOKIE-ECHO now selects sctp_sf_do_dupcook_d(), which only
    sends another COOKIE-ACK

Can an idle peer that answers heartbeats then keep the orphaned association
alive, which is the outcome this patch wants to avoid?

Would it make sense to allocate the SHUTDOWN chunk before queueing the
COOKIE-ACK, or to abort the association on failure?

[Severity: High]
This is a pre-existing issue, but does the else branch of this check in
sctp_sf_do_dupcook_a() leave a one-to-one socket that is still open unable to
receive data?

When the peer's SHUTDOWN arrives with local data unacknowledged,
sctp_cmd_new_state() moves the socket to CLOSING and sets RCV_SHUTDOWN. If the
peer then restarts and the application has not called close() or shutdown(),
the association returns to ESTABLISHED, but the socket is only updated if it
was in CLOSED:

net/sctp/sm_sideeffect.c:sctp_cmd_new_state() {
	...
		if (sctp_state(asoc, ESTABLISHED) && sctp_sstate(sk, CLOSED))
			inet_sk_set_state(sk, SCTP_SS_ESTABLISHED);
	...
}

The socket stays in CLOSING and RCV_SHUTDOWN is never cleared.

For new incoming DATA, sctp_ulpevent_make_rcvmsg() marks the TSN as received,
so it will be acknowledged to the peer. The event is then dropped:

net/sctp/ulpqueue.c:sctp_ulpq_tail_event() {
	...
	if (sk->sk_shutdown & RCV_SHUTDOWN &&
	    (sk->sk_shutdown & SEND_SHUTDOWN ||
	     !sctp_ulpevent_is_notification(event)))
		goto out_free;
	...
}

Can this acknowledge user data and silently discard it, while recvmsg() keeps
reporting end of file on an association that both sides consider ESTABLISHED?

[Severity: High]
This isn't a bug introduced by this patch, but can a peer still reach the same
end state through sctp_sf_do_dupcook_b(), which has no closed socket check?

net/sctp/sm_statefuns.c:sctp_sf_do_dupcook_b() {
	...
	sctp_add_cmd_sf(commands, SCTP_CMD_NEW_STATE,
			SCTP_STATE(SCTP_STATE_ESTABLISHED));
	if (asoc->state < SCTP_STATE_ESTABLISHED)
		SCTP_INC_STATS(net, SCTP_MIB_CURRESTAB);
	sctp_add_cmd_sf(commands, SCTP_CMD_HB_TIMERS_START, SCTP_NULL());
	...
}

The sequence would be:

  - the local side connects, and in COOKIE_WAIT or COOKIE_ECHOED the peer
    sends an INIT with one init tag
  - sctp_sf_do_unexpected_init() replies with a signed cookie, in which
    sctp_tietags_populate() has copied the live my_vtag
  - the peer completes the handshake using a different init tag
  - the application calls close(), and the association stays in a SHUTDOWN_*
    state because of unacknowledged data
  - the peer sends the saved COOKIE-ECHO before the cookie expires

sctp_sf_do_5_2_4_dupcook() handles COOKIE-ECHO in every SHUTDOWN_* state, and
sctp_tietags_compare() selects action 'B' because my_vtag matches and
peer_vtag differs. The association then goes back to ESTABLISHED on a dead
socket.

T5 expiry is ignored in ESTABLISHED, and each HEARTBEAT-ACK resets
overall_error_count. Can the peer then hold the association and its socket
memory for as long as it answers heartbeats?

For a one-to-one socket, sctp_cmd_new_state() can also move sk_state from
CLOSED back to ESTABLISHED. Would the final release then hit the same
"Attempt to release TCP socket in state" message in inet_sock_destruct(),
which returns early and skips the inet_opt and dst releases?

Should sctp_sf_do_dupcook_b() have a similar check for closed sockets?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227172253.4105668-1-w453y.me%40gmail.com
