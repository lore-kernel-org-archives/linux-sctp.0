Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712357;
	b=WXsrS928UI+Qoa24CvhBWzBSRupDINnat8Hy0zZL5sOw2ot8KvJfJJEYHWhfUCdpWhUt
	 /LnGvWrSmuSsrAM2J95NuVEH08lrOvMOYxnNCzgsSsJvv7siXyCubKvZ8EhHKeZ07kV73
	 VzjEQDA3N5twQsotI/pX8ySxHjj3g7pBO0z0RlbFvPHCdTVu5fwYvXhUYrRr/Quk9VN2N
	 z9yswrl7nWtDqu7KLAYfg7AbpQWQhf/VU7R5t301exRshNpxrVMokpxxQdp+b5NB/HBBW
	 YTLYGNGeEGRZKl8JeHGit+GgReDOzrvf/3ezCSbAmr4wlYAAnm5mkAjSMnw1f579iQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712357;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hg9aHNS6BJjJ8iRRCFaCKniW162u87yiOS78Fe/8baM=;
	b=MK8DEJvP6JIxw5nJDaQTTfHe+eRt27hrikfkRINEgOe9H1lNggb2ThjnhYIID9q4rcMO
	 Opst6xuIlsWiKxP+zJ6YDPf9cEJ+us0uGsGVOLY+MmwjfuA6bC8t4+N1CZwZ347jCpxER
	 G18GL86p9eS29yZJGoHihsNxxOUPm80x40rS8DV0Gweg4+HWlYjf2RifFEKNItkAlzzYZ
	 YVJ3H2HoC7vEi9PBVbuvvwNho0bWr+S38dVQZKAUkRTLBXGsq8Kh5OGEbBQfyZJzlqNPH
	 nBAFhBxNNC+YoKftdMHtAyaL87FZLLvbCUP57Mr9rCF/pwXiRtE8O3bqh6pP/KtPfMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMUxDRf6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CFA606A69A;
	Thu, 31 Dec 2026 10:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMUxDRf6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3AF61F000DC;
	Thu, 31 Dec 2026 10:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798712356;
	bh=hg9aHNS6BJjJ8iRRCFaCKniW162u87yiOS78Fe/8baM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hMUxDRf6I78F/0H/l1gN4ZcalZXpQ6N00RWFQlq15fmjmy8YIXCPsKaQEb2IyLknY
	 /o3JtokzOQYXGcGX4SZI3YNZWswmEmeL4TmikqLb0tBX5sKXCtF+vCRum0O5oVhxxP
	 GP7P5LW1VyJM+9P4ZJ4vdN0amBtgrlxYGGl5yD4Tf4fnp5gvOEb44ZHRrdTdlu4Ixy
	 3yNPR3XtNVq3xS6f26MovD/5l8I/ZuqIOETxahYUQ0PAFf1THKFXJLG/vH5phAQ3kh
	 rLACf1WaDIlhtHRfga8+zX0wIFncoTNF8TK8Ra3dqqgNuM2TjsBopuViGBRSY1yrWq
	 inxMbNo5Ge6Xw==
Subject: Re: [PATCH net 3/3] sctp: end partial delivery when the association
 shuts down
From: netdev-bot+sashiko@kernel.org
To: valentin@devling.xyz
Cc: netdev@vger.kernel.org, linux-sctp@vger.kernel.org,
 marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, austin.linux@gmail.com
Date: Thu, 31 Dec 2026 10:19:15 +0000
Message-ID: <179871235550.2435140.4329313790315413174@kernel.org>
In-Reply-To: <20261228221204.3204097-4-valentin@devling.xyz>
References: <20261228221204.3204097-4-valentin@devling.xyz>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 4 (1) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] For I-DATA (message interleaving) associations, the abort_pd()
  call added to sctp_cmd_delete_tcb() queues…
- [Medium] sctp_cmd_delete_tcb() calls sctp_ulpq_flush() before
  abort_pd().
- [Medium] The new abort_pd() call in sctp_cmd_delete_tcb() can make
  events readable without waking the reader.
- [Medium] sctp_cmd_delete_tcb() now calls abort_pd() for every
  association it deletes, including the temporary ones created to answer…
- [Low] The changelog understates a hard dependency.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the
  association restart path still flushes the ULP queues without ending…
- [Medium] This problem wasn't introduced by this patch, but the two
  abort_pd implementations fill in SCTP_PARTIAL_DELIVERY_ABORTED…
- [Low] This problem wasn't introduced by this patch, but the comment in
  sctp_ulpevent_make_pdapi() says pdapi_flags is 'Currently unused',…

--

sctp: end partial delivery when the association shuts down

This commit makes sctp_cmd_delete_tcb() flush the ULP queues and call
abort_pd(), so that an association that shuts down during partial delivery
no longer leaves sp->pd_mode set. Before this, a one-to-many socket at the
default SCTP_FRAGMENT_INTERLEAVE level stopped delivering data for all
associations. Readers subscribed to the event now get
SCTP_PARTIAL_DELIVERY_ABORTED.

> Austin Schuh's patch "sctp: end partial delivery when the association
> restarts" fixes the same after a restart.

[Severity: High]
This is a pre-existing issue, but is the restart case still open in this
tree? The patch named here does not appear to be applied.

For an association in state ESTABLISHED or later, sctp_assoc_update() flushes
the queues without ending partial delivery:

net/sctp/associola.c:sctp_assoc_update() {
    ...
	if (asoc->state >= SCTP_STATE_ESTABLISHED) {
    ...
		sctp_stream_clear(&asoc->stream);
    ...
		sctp_ulpq_flush(&asoc->ulpq);
    ...
}

This leaves ulpq->pd_mode, sp->pd_mode and the per-stream pd_mode and
pd_mode_uo flags set. If the peer restarts during partial delivery, the rest
of the message never comes:

sctp_sf_do_dupcook_a()
  sctp_sf_do_assoc_update()
    sctp_assoc_update()

At the default SCTP_FRAGMENT_INTERLEAVE level, sctp_ulpq_tail_event() then
puts events from every other association on the one-to-many socket into
sp->pd_lobby, where the reader does not see them.

Should the restart fix go in together with this one, so that the flush in
sctp_assoc_update() is also paired with abort_pd()?

> Without the previous patch, more closed sockets would get the event.

[Severity: Low]
Could the changelog name the prerequisite and describe what happens without
it? "The previous patch" has no meaning once this is in git history or picked
to a stable tree.

The prerequisite looks to be "sctp: do not queue a partial delivery event on
a closed socket". Its own changelog says that the queued event holds a
reference on the association, which holds the socket, so neither is ever
freed and the port stays in use.

If this patch were backported alone, the graceful shutdown of a closed socket
would become a new way to reach that leak when the application subscribed to
SCTP_PARTIAL_DELIVERY_EVENT:

sctp_close()
  sctp_primitive_SHUTDOWN()
  ...
  sctp_cmd_delete_tcb()
    abort_pd()

> diff --git a/net/sctp/sm_sideeffect.c b/net/sctp/sm_sideeffect.c
> index d2e63d9fda47e..ca1793ada820d 100644
> --- a/net/sctp/sm_sideeffect.c
> +++ b/net/sctp/sm_sideeffect.c
> @@ -919,6 +919,10 @@ static void sctp_cmd_delete_tcb(struct sctp_cmd_seq *cmds,
>  {
>  	struct sock *sk = asoc->base.sk;
>  
> +	sctp_ulpq_flush(&asoc->ulpq);
> +	/* That frees the rest of a message in partial delivery.  End it. */

[Severity: Medium]
Does flushing before abort_pd() in sctp_cmd_delete_tcb() also discard
complete messages that were already acknowledged?

Suppose message A is in partial delivery and is never finished, and the peer
then sends a complete fragmented message B, unordered or on another stream.
For DATA, sctp_ulpq_retrieve_partial() stops at B's first fragment, so B
waits in ulpq->reasm:

net/sctp/ulpqueue.c:sctp_ulpq_retrieve_partial() {
    ...
		case SCTP_DATA_FIRST_FRAG:
			if (!first_frag)
				return NULL;
    ...
}

abort_pd() would normally hand such messages to the reader:

DATA:
sctp_ulpq_abort_pd()
  sctp_ulpq_clear_pd()
    sctp_ulpq_reasm_drain()

I-DATA:
sctp_intl_abort_pd()
  sctp_intl_reap_ordered()

After the flush, both find empty queues and B is silently dropped at graceful
shutdown. sctp_cmd_assoc_failed() calls abort_pd() with the queues intact, so
B is delivered there.

These messages were also lost before this patch, in sctp_association_free(),
so this is not a new loss. The new comment only mentions the rest of the
message in partial delivery, though.

Swapping the two calls may not be enough. With frag_interleave set,
sctp_ulpq_reasm_drain() can enter partial delivery again through
sctp_ulpq_set_pd().

If flushing first is deliberate for that reason, could the comment and the
changelog say that complete messages are dropped too?

> +	asoc->stream.si->abort_pd(&asoc->ulpq, GFP_ATOMIC);

[Severity: Medium]
For I-DATA associations, can this abort_pd() call in sctp_cmd_delete_tcb()
queue SCTP_PARTIAL_DELIVERY_ABORTED after SCTP_SHUTDOWN_COMP for the same
association?

sctp_sf_do_9_2_final() and sctp_sf_do_4_C() in net/sctp/sm_statefuns.c add
SCTP_CMD_EVENT_ULP for SHUTDOWN_COMP before SCTP_CMD_DELETE_TCB. The I-DATA
enqueue path puts that event straight on the receive queue:

net/sctp/stream_interleave.c:sctp_enqueue_event() {
    ...
	skb_queue_splice_tail_init(skb_list,
				   &sk->sk_receive_queue);
    ...
}

sctp_intl_stream_abort_pd() then appends one event behind it for each stream
in partial delivery:

	__skb_queue_tail(&sk->sk_receive_queue, sctp_event2skb(ev));

An application subscribed to both events that drops its per-association state
on SHUTDOWN_COMP would then get notifications for an association id that is
already gone.

The DATA path keeps the order, because sctp_ulpq_tail_event() holds
SHUTDOWN_COMP in sp->pd_lobby until partial delivery ends.
sctp_cmd_assoc_failed() also calls abort_pd() before it queues COMM_LOST.

Could abort_pd() run before SHUTDOWN_COMP is queued on the shutdown path?

The changelog does not mention this ordering. It also does not say that
I-DATA associations never had the socket-wide hang it describes, since the
I-DATA code does not touch sp->pd_mode. Would that be worth adding?

[Severity: Medium]
Can this abort_pd() call make events readable without waking the reader?

Take a one-to-many socket with SCTP_FRAGMENT_INTERLEAVE above 0 and two
associations in partial delivery, where one of them shuts down gracefully.
Its SHUTDOWN_COMP is placed in sp->pd_lobby without a wakeup.

sctp_clear_pd() then takes its else branch, because the other association
still holds sp->pd_mode. It moves the skbs but still returns 0:

net/sctp/ulpqueue.c:sctp_clear_pd() {
    ...
				if (event->asoc == asoc) {
					__skb_unlink(skb, &sp->pd_lobby);
					__skb_queue_tail(&sk->sk_receive_queue,
							 skb);
				}
    ...
	return 0;
}

If the application did not subscribe to SCTP_PARTIAL_DELIVERY_EVENT, or the
event allocation failed, ev is NULL and sctp_ulpq_abort_pd() skips the
wakeup:

	if ((sctp_ulpq_clear_pd(ulpq) || ev) && !sp->data_ready_signalled) {
		sp->data_ready_signalled = 1;
		sk->sk_data_ready(sk);
	}

sctp_cmd_new_state() does not call sk_state_change() for UDP-style sockets,
and nothing is queued after abort_pd() on this path. A reader blocked in
recvmsg(), poll() or epoll would then not learn about the queued data or
SHUTDOWN_COMP until unrelated traffic wakes it.

The return value of sctp_clear_pd() predates this patch, and these skbs
previously stayed in sp->pd_lobby. On the sctp_cmd_assoc_failed() path, the
COMM_LOST event queued afterwards could wake the reader.

Should sctp_clear_pd() return 1 when its else branch moves at least one skb?

[Severity: Medium]
Is the flush and abort needed in sctp_cmd_delete_tcb() when asoc->temp is
set?

sctp_sf_do_5_1B_init() and sctp_sf_do_unexpected_init() delete a temporary
association for each INIT they answer, before the peer has returned a valid
cookie. If the endpoint has interleaving enabled and the INIT lists I-DATA,
abort_pd is sctp_intl_abort_pd(), which walks every inbound stream:

net/sctp/stream_interleave.c:sctp_intl_abort_pd() {
    ...
	for (sid = 0; sid < stream->incnt; sid++) {
		struct sctp_stream_in *sin = SCTP_SI(stream, sid);
    ...
}

stream->incnt comes from the peer's INIT and can reach 65535 with the default
local limit. Each such INIT, even from a spoofed source, would add a full
stream scan, although a temporary association has never accepted DATA.

INIT handling already does work proportional to the stream count, so this is
a constant-factor increase, and its cost has not been measured.

Would skipping both calls for asoc->temp avoid the scan without weakening the
fix?

[Severity: Medium]
This isn't a bug introduced by this patch, but the two abort_pd()
implementations that can be called here fill in SCTP_PARTIAL_DELIVERY_ABORTED
differently.

The DATA version passes zeros for the stream and the sequence number:

net/sctp/ulpqueue.c:sctp_ulpq_abort_pd() {
    ...
		ev = sctp_ulpevent_make_pdapi(ulpq->asoc,
					      SCTP_PARTIAL_DELIVERY_ABORTED,
					      0, 0, 0, gfp);
    ...
}

The I-DATA version passes the real values:

net/sctp/stream_interleave.c:sctp_intl_stream_abort_pd() {
    ...
	ev = sctp_ulpevent_make_pdapi(ulpq->asoc, SCTP_PARTIAL_DELIVERY_ABORTED,
				      sid, mid, flags, gfp);
    ...
}

When a DATA association is aborted or shut down during partial delivery on a
nonzero stream, a subscriber therefore sees pdapi_stream and pdapi_seq as 0
and cannot tell which stream was affected. include/uapi/linux/sctp.h does not
document the difference in struct sctp_pdapi_event.

Could sctp_ulpq_abort_pd() report the real stream and sequence number, or
could the header document that they are not valid for DATA?

[Severity: Low]
This is a pre-existing issue, but is the pdapi_flags comment in
sctp_ulpevent_make_pdapi() out of date?

net/sctp/ulpevent.c:sctp_ulpevent_make_pdapi() {
    ...
	 * pdapi_flags: 16 bits (unsigned integer)
	 *   Currently unused.
	 */
	pd->pdapi_type = SCTP_PARTIAL_DELIVERY_EVENT;
	pd->pdapi_flags = flags;
    ...
}

sctp_intl_abort_pd() and sctp_intl_skip() in net/sctp/stream_interleave.c
pass 0x1 for an unordered partial delivery, and that value is stored in
pdapi_flags.

> +
>  	/* If it is a non-temporary association belonging to a TCP-style
>  	 * listening socket that is not closed, do not free it so that accept()
>  	 * can pick it up later.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228221204.3204097-1-valentin%40devling.xyz
