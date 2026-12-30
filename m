Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643794;
	b=hbE1EjOwVxW63l/xAcehNCD5BRZBqbsySWexm5Lg96V29MroORaxxdmwKJJLFIjkjzyj
	 KQN61Yr9hxBCRIIuAQ7Y3nyDMcj1prI9dI8LxB/yZVYHt0sBUvrxtLZqq6wAkvRkSS4jM
	 GxoUUi3d4oLjOx8S/cW8Yb5wfDT4wg0uGGiNvflwhtgZh549oQuMsFHjXLvSIBfnt32u1
	 wMVMXxg3jAHvZOlMclNbjOwndf9KOwxu5+KapKYuNrAGGFmzG1e7BbHSwl+4OX7MnG8+d
	 0mgFHY9pK9vA5RofRm8VoDafmWvVTuGO+uWYxHoAJf7wKcKE01QH1dqDF3TjHQbOYCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643794;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3+l33W6MDbwjAXOYpdhaWMPDpDEbOd9URy/bXr9HJPE=;
	b=VpVGIbMh5lSPAN/LIX+aT3Ob6t89UdjV+zraW8BcSJGqEdppmsteakwgGt05DEe7sD2u
	 JhBvH66pCe8egUfJYuKNdIKo7DVDvqaCn0u14cD4HlcXrz9lThAUUSqXaMzJbUCtwx9SF
	 WY4qbRd7OrRS2twdR2bssunoQku9Cl2e37HkfLX49rLDsVjQeZNwahDxfTr4/aqvVx57y
	 2GAhAzFlJxNCV++lQmJONSWMAx+f1y4dfMyKx4d3ye0WdvPbVUvXal+LeKs/Noutrp6+D
	 5xbDMV89FcpqS/mziqjKlmzljlxQivS1cm2s8OEzuoROFyBEJDP4eJtNvb2S1VfkYRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ap7GbYyO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A219F606A6AB;
	Wed, 30 Dec 2026 15:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ap7GbYyO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 727961F00AE9;
	Wed, 30 Dec 2026 15:16:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643794;
	bh=3+l33W6MDbwjAXOYpdhaWMPDpDEbOd9URy/bXr9HJPE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ap7GbYyOCxsvb/NVjIXRvQLRLVkAsX9KVjOYyLSEoBhqpeGWgqTJ1cgZc5WUF5DEZ
	 RdO6kQrej5aWWjemKyyJj2YOrDX00k/7px+KJXuFL+gaKVXhvxDc6rJFFM+Jhw9XNT
	 Anc/f1iXqgF4WpuUY1AvZEy6nDXc3xUhukV1VOIQGkZYlXamEhfw2Qj+Z/y7W+r3AT
	 4yphuwLUhXFChnHGbcaJaIAC7zhHEZID4RuLLWig1NWCR/DA3bRkYWcLQtwNqZOR/v
	 Dq7PDn7xYXMmMSsByUjb374bGM05ffing2uEScxwWZEbVC9lZBLpJd0bOA12eNoHKX
	 lhyqXiQjNjCUA==
Subject: Re: [PATCH net v3 06/10] sctp: end partial delivery when the
 association restarts
From: netdev-bot+sashiko@kernel.org
To: austin.linux@gmail.com
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, zhangminghui01@kylinos.cn
Date: Wed, 30 Dec 2026 15:16:33 +0000
Message-ID: <179864379302.2435140.7578884235257426996@kernel.org>
In-Reply-To: <20261226231437.304988-7-austin.linux@gmail.com>
References: <20261226231437.304988-7-austin.linux@gmail.com>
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

Critical: 0 · High: 1 (1) · Medium: 1 (1) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The new abort_pd() call in sctp_assoc_update() can queue an
  SCTP_PARTIAL_DELIVERY_ABORTED event on the receive queue of a socket…
- [Medium] The patch moves sctp_stream_clear() after sctp_ulpq_flush().
- [Low] The changelog understates the I-DATA impact.
- [Low] The changelog says of the stuck state that "Only a FORWARD TSN
  ends it".

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the same
  socket-wide stall is reachable without a restart.
- [Medium] This problem wasn't introduced by this patch, but the new
  restart call exposes it on another path.

--

sctp: end partial delivery when the association restarts

When a peer restarts an association during partial delivery,
sctp_assoc_update() flushes the ULP queues but leaves partial delivery on, so
later data can be held back indefinitely. This patch calls the abort_pd
operation after the flush and moves sctp_stream_clear() after it, so the
I-DATA event can still name the aborted message.

>  - Only a FORWARD TSN ends it, and a peer only sends one if it uses
>    PR-SCTP and abandons a message.

[Severity: Low]
This isn't a bug in the code, but is "Only a FORWARD TSN ends it" accurate?

A successful SSN/TSN association reset through RE-CONFIG also ends partial
delivery while keeping the association. In net/sctp/stream.c, both
sctp_process_strreset_tsnreq(), for an accepted incoming request, and
sctp_process_strreset_resp(), for a successful response to a local request,
do this:

	asoc->stream.si->abort_pd(&asoc->ulpq, GFP_ATOMIC);

This needs reconf_enable, which is off by default. Could the sentence be
qualified to mention it?

> With I-DATA, the kernel still delivers new messages.  But it never tells
> the application that the rest of the partly delivered message won't
> come.

[Severity: Low]
This isn't a bug in the code, but does this paragraph understate what goes
wrong with I-DATA before the patch?

On restart, sctp_stream_clear() calls sctp_stream_in_reset() in
net/sctp/stream.c, which only does this:

	sin->mid = 0;
	sin->skip_valid = 0;
	sin->skip_valid_uo = 0;

So pd_mode, pd_mode_uo, fsn and fsn_uo keep their values from before the
restart. Two more failures seem to follow on that stream.

First, a later message that needs partial delivery to make progress can't
start it. sctp_intl_retrieve_first() skips the stream:

	if (csin->pd_mode)
		continue;

and sctp_intl_retrieve_first_uo() does the same with pd_mode_uo.

Second, sctp_intl_reasm() can match a fragment of the new MID 0 message
against the stale fsn, if that fragment arrives before the new first
fragment:

	if (sin->pd_mode && event->mid == sin->mid &&
	    event->fsn == sin->fsn)
		retval = sctp_intl_retrieve_partial(ulpq, event);

That would deliver it as the continuation of the old message.

The new call fixes both through sctp_intl_abort_pd(). Could the changelog
mention them, so that a stable backporter doesn't read the I-DATA half as
only a missing notification?

> diff --git a/net/sctp/associola.c b/net/sctp/associola.c
> index c5d520c8d799a..0c9e0740bdbcd 100644
> --- a/net/sctp/associola.c
> +++ b/net/sctp/associola.c
> @@ -1135,17 +1135,22 @@ int sctp_assoc_update(struct sctp_association *asoc,
>  		asoc->ctsn_ack_point = new->ctsn_ack_point;
>  		asoc->adv_peer_ack_point = new->adv_peer_ack_point;
>  
> -		/* Reinitialize SSN for both local streams
> -		 * and peer's streams.
> -		 */
> -		sctp_stream_clear(&asoc->stream);
> -
>  		/* Flush the ULP reassembly and ordered queue.
>  		 * Any data there will now be stale and will
>  		 * cause problems.
>  		 */
>  		sctp_ulpq_flush(&asoc->ulpq);
>  
> +		/* That frees the rest of a message in partial delivery.
> +		 * End it, before the streams forget which message it was.
> +		 */
> +		asoc->stream.si->abort_pd(&asoc->ulpq, GFP_ATOMIC);

[Severity: High]
Can this call in sctp_assoc_update() leak the socket, endpoint, association
and event skb when userspace has already closed the socket?

The case is a peer restarting an association that is in partial delivery
while the closed socket is still in SHUTDOWN_PENDING or SHUTDOWN_SENT, with
SCTP_PARTIAL_DELIVERY_EVENT subscribed.

If the application has read everything delivered so far and the ulpq queues
are empty, sctp_close() purges the receive queue once and starts a graceful
shutdown without looking at pd_mode:

sctp_close()
  sk->sk_shutdown = SHUTDOWN_MASK;
  sctp_queue_purge_ulpevents(&sk->sk_receive_queue)
  sctp_primitive_SHUTDOWN()

The peer then sends INIT and COOKIE ECHO:

sctp_sf_do_5_2_4_dupcook()
  sctp_sf_do_dupcook_a()
    sctp_assoc_update()
      abort_pd()
        __skb_queue_tail(&sk->sk_receive_queue, sctp_event2skb(ev));

Neither sctp_ulpq_abort_pd() nor sctp_intl_stream_abort_pd() checks
sk_shutdown before queueing. Normal delivery in sctp_ulpq_tail_event() does:

	if (sk->sk_shutdown & RCV_SHUTDOWN &&
	    (sk->sk_shutdown & SEND_SHUTDOWN ||
	     !sctp_ulpevent_is_notification(event)))
		goto out_free;

Nothing drains sk_receive_queue after sctp_close(). The event holds an
association reference from sctp_ulpevent_set_owner(), and the association
holds the endpoint and the socket. When the shutdown completes,
sctp_association_free() only drops its own reference, so
sctp_association_destroy() would never run.

Would it make sense for both abort_pd implementations to skip the event when
the socket is fully shut down, while still clearing the partial delivery
state?

[Severity: Medium]
This is a pre-existing issue, but the new call exposes it on the restart
path: should the event identify the aborted message for DATA as well?

sctp_intl_abort_pd() reports the real stream, MID and unordered flag. For
DATA, sctp_ulpq_abort_pd() in net/sctp/ulpqueue.c always passes zeros:

	ev = sctp_ulpevent_make_pdapi(ulpq->asoc,
				      SCTP_PARTIAL_DELIVERY_ABORTED,
				      0, 0, 0, gfp);

After a restart without I-DATA, an application whose partly delivered message
was on stream 5 is told that stream 0, sequence 0 was aborted. Nothing in
struct sctp_pdapi_event says that these fields aren't filled in for DATA.

The new comment, "End it, before the streams forget which message it was",
also only holds for I-DATA.

The later patch "sctp: only abort the partial delivery a FORWARD TSN skips"
records pd_sid, pd_ssn and pd_unordered in struct sctp_ulpq, but
sctp_ulpq_abort_pd() still passes zeros at the end of the series. Could it
use those fields?

[Severity: High]
This isn't a bug introduced by this patch, but can the same socket-wide stall
be reached without a restart, when an association using DATA finishes a
graceful shutdown during partial delivery?

A peer can start partial delivery, withhold the rest of the message, and then
complete a shutdown. sctp_sf_do_9_2_final() and sctp_sf_do_4_C() in
net/sctp/sm_statefuns.c both queue the delete directly:

	sctp_add_cmd_sf(commands, SCTP_CMD_DELETE_TCB, SCTP_NULL());

which leads to:

sctp_cmd_delete_tcb()
  sctp_association_free()
    sctp_ulpq_free()
      sctp_ulpq_flush()

Nothing on that path calls abort_pd or sctp_clear_pd(), so the association's
count in sp->pd_mode is never dropped.

On a one-to-many socket with fragment interleave off, the default,
sctp_ulpq_tail_event() then puts messages and notifications from every other
association in sp->pd_lobby until the socket is closed.

Could a follow-up end partial delivery when the association is freed?

> +
> +		/* Reinitialize SSN for both local streams
> +		 * and peer's streams.
> +		 */
> +		sctp_stream_clear(&asoc->stream);

[Severity: Medium]
With sctp_stream_clear() now after sctp_ulpq_flush() in sctp_assoc_update(),
can pending ordered DATA be sent with an SSN or MID from before the restart?

Freeing data events in the flush can send a window update SACK and flush the
outqueue, if enough receive window is released and the outqueue isn't corked:

sctp_ulpq_flush()
  sctp_ulpevent_free()
    sctp_ulpevent_release_data()
      sctp_assoc_rwnd_increase()
        sctp_outq_tail(&asoc->outqueue, sack, GFP_ATOMIC)
          sctp_outq_flush()

sctp_assoc_update() runs from the state function, before the command
interpreter corks the queue. Any unsent DATA that goes out here is numbered
in sctp_packet_append_data():

	sctp_chunk_assign_tsn(chunk);
	asoc->stream.si->assign_number(chunk);

That gives it a TSN from the new association, but an SSN or MID from outgoing
counters that sctp_stream_clear() has not reset yet. Before this patch those
counters were already zero at this point.

In sctp_sf_do_dupcook_a() the outqueue is purged afterwards, which limits the
effect. In sctp_sf_do_dupcook_b(), with the association already established,
no purge is queued. The chunk would then be retransmitted with the stale
number, and the peer would hold it while waiting for SSN 0.

Could the outgoing counters be reset before sctp_ulpq_flush(), with only the
incoming stream state reset after abort_pd()? Corking the outqueue across the
flush might also work.

> +
>  		/* reset the overall association error count so
>  		 * that the restarted association doesn't get torn
>  		 * down on the next retransmission timer.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226231437.304988-1-austin.linux%40gmail.com
