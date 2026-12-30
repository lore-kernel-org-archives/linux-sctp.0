Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643800;
	b=lf92A3QpHVUccUzFU6xJijPNDSCW6q7e5GYBTn7Tf1M79mquXNdaKZxDExSDbrm/P53D
	 cAAlNHF0Plzbd2HnHgMlXMJCG1gc5gxi8+s2BQUst9yEOIcLYaZk8U1Ru/eyV6tnM+lk7
	 RsnA5k9BqmQaDTtBsKna9Mtso2gVRGHtRaU1sygVKiH2iZFmgYTRJXJfmK8x4BdOvvgag
	 y29QdP1I8ckVnzbTjITy34eRdIDR0OhtaQHMNWzlzR0Ww6hO+qkiRGgEP393HUZVYI2h9
	 q/fVNPGXDj4/0bosVBzk0giMJHgPwQPExTOBuHSOFfxDzRPmt0CQydFBTt7dMyTChCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643800;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=uz9Rxk++VS44tf13q2LDO4o671FLUH8+fr2sEQVXKzg=;
	b=1fX5eC0YmvDQC3xeNb/40Nzt6yUWAcK6bxE3bNZi5z8UksP5ughOJtHM88tey4pxNzg7
	 eZPqaZJ59BUPcVn/s7yVBvBZdk/0XTOJu/Tw9WBaxQds1AqnJCkCYM7QuOL4ZiBclbrnR
	 t1i8GSUDsujLmied9r5ewj2IvextHVHG/svphKUSQZbwBDC2TY871gjAqcK0tNu59r9dm
	 4PV0+qcN2kwjVh7bFRnxlYXVwAqiTovtxVBLDq0dtDp+LWA0GNuxpvOVDzO1OO5UXEzFG
	 BcQwpczihEt8VdAXwc4hWjWVYX3vHxzsblMiOge7NCFctGGuLOrSjgcxDu/G1fxSyBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+rbrv18;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E72606A6AE;
	Wed, 30 Dec 2026 15:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+rbrv18
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAE4F1F000DA;
	Wed, 30 Dec 2026 15:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643799;
	bh=uz9Rxk++VS44tf13q2LDO4o671FLUH8+fr2sEQVXKzg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=W+rbrv18XHXE73cDGCcHUg3CgniYszaY5MiCjKZAk15/qLTwTOh+kiaeDNa0DBhmF
	 o0nXUCPb60AT+w32zunErCA/45qIltG85+Bjo2SZUwP+wjSoOVdksnnAjRwP3ZgV1q
	 qDz+nAgJLWrDJkId7sQ8HK2GYBPkmWpN6wrd14xvxbaMSyBca/ch7MVYa2VZ9tOWUk
	 /0Onlqh8m4G5bLx4QJkU9zCGyL5ci8+zFgKJye/rpkTLSMUCmEwWxoLsOLoxw4HHRQ
	 Uhk7Mz+C+q6hVfvvdyKdsWvWJwoJ6tbXHaK95qNFxNO0QdbljoOnS2XqnhIHPlBsb3
	 Cg6XmvSJG7NsA==
Subject: Re: [PATCH net v3 10/10] selftests: net: sctp: feed the receiver
 exact chunk sequences
From: netdev-bot+sashiko@kernel.org
To: austin.linux@gmail.com
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, zhangminghui01@kylinos.cn
Date: Wed, 30 Dec 2026 15:16:38 +0000
Message-ID: <179864379853.2435140.3455545390334682392@kernel.org>
In-Reply-To: <20261226231437.304988-11-austin.linux@gmail.com>
References: <20261226231437.304988-11-austin.linux@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 12 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 8

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The fwdtsn_beside_live_pd case claims to check that a FORWARD
  TSN does not abort a live partial delivery, but it never checks that a…
- [Medium] Some ordering cases cannot tell the messages apart.
- [Medium] An ABORT that the receiver sends is not counted if
  expect_chunk() reads it.
- [Medium] After each step, drain() sleeps a fixed 30 ms and then does
  non-blocking reads.
- [Low] The comment on note_pdapi() says "Every partial delivery here is
  on stream 1", which the test table contradicts.
- [Low] The comment on unordered_skip_remembered says "The skip is still
  remembered just short of that distance", but no distance has been…
- [Low] The restart and FORWARD TSN cases count partial delivery aborts
  but do not record when each one was read.
- [Low] receiver_socket() returns KSFT_SKIP only if errno is
  EPROTONOSUPPORT, but socket(AF_INET, SOCK_SEQPACKET, IPPROTO_SCTP)…
- [Low] setup() does not wait for veth0 in SRV_NS to become able to
  transmit, and handshake() sends INIT only once.
- [Low] selftests: net: peer_socket() fails instead of skipping without
  AF_PACKET
- [Low] selftests: net: unaligned and aliasing-unsafe uint16_t read in
  ip_csum()

Unanswered issues:
- [Low] The comment above test_fwdtsn_names_ordered_pd() in
  sctp_inject.sh says the FORWARD TSN "names the message but stops below…

--

selftests: net: sctp: feed the receiver exact chunk sequences

This commit adds sctp_inject, a scripted SCTP peer that sends exact chunk
sequences to the kernel receiver over AF_PACKET on a veth. It comes with a
shell wrapper and cases for late and early fragments of skipped messages,
FORWARD TSN handling around partial delivery, and when partial delivery of
DATA starts and ends.

> diff --git a/tools/testing/selftests/net/sctp_inject.c b/tools/testing/selftests/net/sctp_inject.c
> new file mode 100644
> index 0000000000000..8b07fea8c7a3c
> --- /dev/null
> +++ b/tools/testing/selftests/net/sctp_inject.c
> @@ -0,0 +1,859 @@

[ ... ]

> +	/* The skip is still remembered just short of that distance. */
> +	{ .name = "unordered_skip_remembered", .intl = true,

[Severity: Low]
This isn't a bug, but what does "that distance" refer to in the comment on
unordered_skip_remembered in the tests[] table of sctp_inject.c?

The entry before it, unordered_skip_highest, doesn't mention a distance. The
2^30 distance is only introduced in the comment on the next entry,
unordered_skip_expires.

Could the two entries be swapped, or the distance be named here?

> +	  .steps = { S_IFWD(0, 1, 1, 0),
> +		     S_IDATA(1, F_U | F_B | F_E, 1, (1U << 30) - 1, 0, LAST),
> +		     S_IDATA(2, F_U | F_E, 1, 0, 1, LAST) },
> +	  .reads = { -LAST } },

[ ... ]

> +	/* A FORWARD TSN about an earlier message, sent twice, must not
> +	 * abort the partial delivery of a live one.
> +	 */
> +	{ .name = "fwdtsn_beside_live_pd",
> +	  .steps = { S_DATA(1, F_B, 1, 0, FRAG), S_DATA(2, 0, 1, 0, FRAG),
> +		     S_FWD(0, 0, 0), S_DATA(3, 0, 1, 0, FRAG), S_FWD(0, 0, 0),
> +		     S_DATA(4, F_E, 1, 0, LAST) },
> +	  .any_reads = 3 * FRAG + LAST },

[Severity: Medium]
Can the fwdtsn_beside_live_pd case in sctp_inject.c pass without any partial
delivery having been live?

It is the only case that uses .any_reads, and check_reads() then looks only
at the byte total and the last MSG_EOR:

	if (r->bytes == t->any_reads && r->eor)
		return true;

A single 3700 byte read of the whole message satisfies that, with no aborts
and an empty receive queue, so the other checks in main() pass too.

The first FORWARD TSN also can't arrive during a partial delivery. TSN 0 is
still missing at that point, so sctp_ulpq_pd_can_start() in
net/sctp/ulpqueue.c returns false:

	if (!TSN_lte(event->tsn, sctp_tsnmap_get_ctsn(&asoc->peer.tsn_map)))
		return false;

Only the second, duplicate FORWARD TSN can arrive while partial delivery is
active, after S_DATA(3, ...).

>From reading the code, the current sequence should be { 3 * FRAG, -LAST }.
Would a .reads list like the other cases use work here?

[ ... ]

> +	/* Messages that waited in the lobby during partial delivery go
> +	 * first when it ends, in order.
> +	 */
> +	{ .name = "pd_lobby_first",
> +	  .steps = { S_DATA(0, F_B, 1, 0, FRAG),
> +		     S_DATA(3, F_B | F_E, 2, 0, LAST),
> +		     S_DATA(4, F_B, 2, 1, FRAG), S_DATA(5, F_E, 2, 1, LAST),
> +		     S_DATA(1, 0, 1, 0, FRAG), S_DATA(2, F_E, 1, 0, LAST) },
> +	  .reads = { FRAG, FRAG, -LAST, -LAST, -(FRAG + LAST) } },

[Severity: Medium]
Would pd_lobby_first in sctp_inject.c notice if the two -LAST reads were
swapped?

One is the end of the partially delivered message on stream 1, and the other
is the whole message waiting on stream 2. send_step() fills every payload
with the same byte, and drain() records only the signed length:

	memset(c, 0x5a, sizeof(c));

	r->len[r->n] = msg.msg_flags & MSG_EOR ? -len : len;

If the lobby were flushed before the final fragment was queued, stream 2's
message would be read in the middle of stream 1's message, and the recorded
list would be the same.

pd_waits_for_fragmented has the same limitation, since SSN 0 and SSN 1 are
both expected as -(FRAG + LAST).

Could the messages be given distinct lengths, as pd_lobby_reaped does with
2 * LAST, or be identified by payload bytes or SCTP_RCVINFO?

[ ... ]

> +/* Every partial delivery here is on stream 1. Without I-DATA, the event
> + * always says stream 0.
> + */

[Severity: Low]
This isn't a bug, but is the first sentence of the note_pdapi() comment in
sctp_inject.c accurate?

early_ordered_data and pd_after_gap both expect a partial delivery on
stream 2:

	S_DATA(5, F_B, 2, 0, FRAG), S_DATA(6, F_E, 2, 0, LAST) },
	.reads = { FRAG, -LAST } },

What seems to hold is that every aborted partial delivery is on stream 1,
which is also what the pdapi_stream != 1 check relies on.

> +static void note_pdapi(const struct sctp_pdapi_event *pe, struct reads *r)
> +{

[ ... ]

> +	printf("partial delivery aborted\n");
> +	r->pd_aborts++;
> +}

[Severity: Low]
Should note_pdapi() in sctp_inject.c also record when the abort was read
relative to the data?

Only a counter is kept, and main() compares the total after the last step:

	if (r.pd_aborts != t->pd_aborts || r.pd_bad) {

In restart_ends_pd, sctp_assoc_update() ends partial delivery during the
S_RESTART step. If the notification instead arrived with or after the first
message of the new association, the reads would still be
{ FRAG, -LAST, FRAG, -LAST } with one abort, and the case would pass.

The current kernel code queues the event at the right point, so this is only
a gap in what the restart and FORWARD TSN cases can detect. Could the abort
be recorded in the reads list, or the count be checked per step?

[ ... ]

> +/* Read everything the receiver has, then note what it sent the peer. */
> +static void drain(int rfd, struct reads *r)
> +{
> +	static uint8_t buf[1 << 16];
> +	uint8_t c[4096];
> +	int n;
> +
> +	usleep(STEP_MS * 1000);
> +	for (;;) {
> +		struct iovec iov = { buf, sizeof(buf) };
> +		struct msghdr msg = { .msg_iov = &iov, .msg_iovlen = 1 };
> +		ssize_t len = recvmsg(rfd, &msg, MSG_DONTWAIT);
> +
> +		if (len < 0)
> +			break;

[Severity: Medium]
What guarantees that the receiver has processed the injected packet by the
time drain() in sctp_inject.c finds the socket empty?

The transmit path only queues the packet to the backlog:

send_pkt()
  sendto()
    veth_forward_skb()
      __netif_rx()

The softirq usually runs as sendto() finishes, but it can be deferred, for
example to ksoftirqd, a threaded backlog, or another CPU with RPS. The fixed
30 ms sleep doesn't bound that delay on a loaded or debug kernel.

A step that expects data would then fail spuriously. A step that expects no
data could pass too early: the last step of unordered_skip_remembered sends a
late fragment that must be dropped, and if it is still in the backlog when
main() runs its checks, everything matches although the fragment was never
examined.

Could this use a bounded wait on something observable, such as a SACK
covering the TSN?

[ ... ]

> +	fd = socket(AF_INET, SOCK_SEQPACKET, IPPROTO_SCTP);
> +	if (fd < 0) {
> +		perror("socket");
> +		exit(errno == EPROTONOSUPPORT ? KSFT_SKIP : KSFT_FAIL);
> +	}

[Severity: Low]
Should peer_socket() in sctp_inject.c skip rather than fail when
AF_PACKET isn't available?

On a kernel without CONFIG_PACKET, and with no af_packet module to load,
__sock_create() in net/socket.c finds no entry in net_families[] and
returns -EAFNOSUPPORT. peer_socket() then calls die(), which exits with
KSFT_FAIL.

The script doesn't catch this earlier, as it only checks for
/proc/net/sctp before tests_run. All 25 cases would then be reported as
failures of the SCTP receive path, when the kernel just lacks something
the test needs.

tools/testing/selftests/net/config sets CONFIG_PACKET=y, so this is seen
only on kernels built without that fragment. Missing SCTP support is
already meant to be a skip, though, and run_helper() passes KSFT_SKIP
through.

Could EAFNOSUPPORT be mapped to KSFT_SKIP here with a message giving the
reason, or would you rather check for AF_PACKET once in sctp_inject.sh,
next to the SCTP check?

[Severity: Low]
Does this skip path in receiver_socket() in sctp_inject.c ever trigger when
SCTP is unavailable?

inet_create() in net/ipv4/af_inet.c starts with a different error, and only
changes it inside the loop:

	err = -ESOCKTNOSUPPORT;
	rcu_read_lock();
	list_for_each_entry_rcu(answer, &inetsw[sock->type], list) {
		...
		err = -EPROTONOSUPPORT;
	}

SCTP is the only SOCK_SEQPACKET user in AF_INET, so without it the list is
empty, ESOCKTNOSUPPORT is returned, and the helper exits with KSFT_FAIL.

sctp_inject.sh checks /proc/net/sctp first, so this is seen only when the
helper is run directly.

errno is also read after perror(), which may have changed it. Could errno be
saved first, and ESOCKTNOSUPPORT be accepted as well?

[ ... ]

> +/* Wait for a packet from the receiver whose first chunk is @type. */
> +static int expect_chunk(uint8_t type, uint8_t *c, size_t size)
> +{
> +	int n, tries;
> +
> +	for (tries = 0; tries < 10; tries++) {
> +		n = recv_pkt(c, size, 500);
> +		if (n >= 4 && c[0] == type)
> +			return n;
> +	}

[Severity: Medium]
Can expect_chunk() in sctp_inject.c hide an ABORT sent by the receiver?

Only drain() passes packets to note_chunks(). Here, packets whose first chunk
isn't the wanted type are dropped without being counted, and chunks bundled
after a matching one aren't looked at.

This matters for restart_ends_pd and restart_ends_pd_idata, where the
handshake runs while an association exists:

send_step()
  handshake()
    expect_chunk(CHUNK_INIT_ACK)

If the receiver sent an ABORT for the old association in that window, the
other checks may not catch it. sctp_cmd_assoc_failed() also calls abort_pd(),
which gives the one partial delivery abort these cases expect, and the new
association would then deliver the same later reads.

The commit message says a case passes only if "the receiver never sends an
ABORT". Would calling note_chunks() on each packet read here close this?

[ ... ]

> diff --git a/tools/testing/selftests/net/sctp_inject.sh b/tools/testing/selftests/net/sctp_inject.sh
> new file mode 100755
> index 0000000000000..84e9b8c958642
> --- /dev/null
> +++ b/tools/testing/selftests/net/sctp_inject.sh
> @@ -0,0 +1,268 @@

[ ... ]

> +	setup_cmd ip -n "$SRV_NS" link set veth0 up || return
> +	setup_cmd ip -n "$PEER_NS" link set veth0 up || return

[Severity: Low]
Is veth0 in SRV_NS guaranteed to be able to transmit by the time setup() in
sctp_inject.sh returns?

It is brought up while its peer is still down, so its TX queue isn't
activated then. When the peer comes up, veth_open() turns the carrier on for
both ends, but the SRV_NS queue is activated later, from the linkwatch work:

linkwatch_do_dev()
  dev_activate()

If the receiver answered before that, noop_qdisc would drop the INIT ACK.
handshake() in sctp_inject.c sends INIT only once, so the case would fail.

This hasn't been observed, and it needs the linkwatch work to be delayed
across several process launches. The ip link show that follows queries only
the PEER_NS device, and I couldn't confirm that ip neigh add always
synchronizes the SRV_NS one.

Would it make sense to wait for operstate UP on the SRV_NS device, or to
resend INIT on timeout?

[ ... ]

> +# The same when the FORWARD TSN names the message but stops below the
> +# fragments handed over.
> +test_fwdtsn_names_ordered_pd()
> +{
> +	run_helper fwdtsn_names_ordered_pd \
> +		"FORWARD TSN reaching the first fragment handed over aborts partial delivery"
> +}
> +
> +test_fwdtsn_names_pd_only()
> +{

[Severity: Low]
This isn't a bug, but does the comment above test_fwdtsn_names_ordered_pd()
in sctp_inject.sh belong to test_fwdtsn_names_pd_only() instead?

In fwdtsn_names_ordered_pd the FORWARD TSN reaches the first fragment handed
over, as the log string says:

	S_DATA(0, F_B, 1, 0, FRAG), S_DATA(1, 0, 1, 0, FRAG),
	S_FWD(0, 1, 0), ...

The case where it stops below the fragment is fwdtsn_names_pd_only, which has
no comment in the script:

	S_DATA(1, F_B, 1, 0, FRAG), S_FWD(0, 1, 0),

[ ... ]

> @@ -0,0 +1,859 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Helper for sctp_inject.sh: a scripted SCTP peer, to send exact chunk
> + * sequences at the kernel's SCTP receiver.
> + *
> + * The receiver is a SOCK_SEQPACKET socket in the current network namespace,
> + * at SRV_ADDR. The peer sends and receives raw frames on veth0 in the
> + * namespace given on the command line, which has no address, so that its
> + * own SCTP stack never sees the association. Each chunk goes in a packet
> + * of its own, and the receiver is read after every step. A test passes
> + * if the reads match, the receiver never sends an ABORT, partial delivery
> + * is aborted as often as expected, and the receiver holds no data at the
> + * end.
> + *
> + * Notation in the tests below: DATA(tsn, flags, sid, ssn, len),
> + * IDATA(tsn, flags, sid, mid, fsn, len), FWD(cum, sid, ssn), FWD_TSN(cum)
> + * and IFWD(cum, sid, unordered, mid), with TSNs relative to the peer's
> + * initial TSN. A read is its length, negative if it ended a message.
> + *
> + * Usage: sctp_inject <peer netns> <test>
> + * Exit status: 0 pass, 1 fail, 4 skip.
> + */
> +#include <endian.h>
> +#include <errno.h>
> +#include <fcntl.h>
> +#include <poll.h>
> +#include <sched.h>
> +#include <stdbool.h>
> +#include <stdint.h>
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <unistd.h>
> +#include <arpa/inet.h>
> +#include <linux/if_packet.h>
> +#include <net/ethernet.h>
> +#include <net/if.h>
> +#include <netinet/in.h>
> +#include <sys/ioctl.h>
> +#include <sys/socket.h>
> +#include <linux/sctp.h>
> +
> +#include "kselftest.h"
> +
> +#ifndef SOL_SCTP
> +#define SOL_SCTP	132
> +#endif
> +
> +#define SRV_ADDR	"10.0.0.1"
> +#define PEER_ADDR	"10.0.0.2"
> +#define SRV_PORT	5000
> +#define PEER_PORT	5001
> +#define PEER_TAG	0x11223344
> +#define PEER_TSN	1000
> +#define PD_POINT	1000
> +#define FRAG		1200	/* payload of a fragment */
> +#define LAST		100	/* payload of a last fragment or whole message */
> +#define STEP_MS		30
> +#define MAX_READS	16
> +#define MAX_STEPS	8
> +#define NO_SID		0xffff	/* a FORWARD TSN that names no stream */
> +
> +#define F_E		0x01
> +#define F_B		0x02
> +#define F_U		0x04
> +
> +#define CHUNK_DATA	0
> +#define CHUNK_INIT	1
> +#define CHUNK_INIT_ACK	2
> +#define CHUNK_SACK	3
> +#define CHUNK_ABORT	6
> +#define CHUNK_COOKIE	10
> +#define CHUNK_COOKIE_ACK 11
> +#define CHUNK_IDATA	64
> +#define CHUNK_FWD	192
> +#define CHUNK_IFWD	194
> +
> +enum step_type { STEP_END, DATA, IDATA, FWD, IFWD, RESTART };
> +
> +struct step {
> +	enum step_type type;
> +	uint32_t tsn;		/* cumulative TSN for FWD and IFWD */
> +	uint8_t flags;		/* the unordered flag for IFWD */
> +	uint16_t sid;
> +	uint32_t seq;		/* SSN or MID */
> +	uint32_t fsn;
> +	int len;
> +};
> +
> +struct test {
> +	const char *name;
> +	bool intl;		/* negotiate I-DATA */
> +	struct step steps[MAX_STEPS];
> +	int reads[MAX_READS];	/* expected; 0 ends the list */
> +	int any_reads;		/* or: this many bytes, last read ending it */
> +	int pd_aborts;		/* expected partial delivery aborts */
> +};
> +
> +#define S_DATA(t, f, s, n, l)	  { DATA, t, f, s, n, 0, l }
> +#define S_IDATA(t, f, s, m, n, l) { IDATA, t, f, s, m, n, l }
> +#define S_FWD(c, s, n)		  { FWD, c, 0, s, n, 0, 0 }
> +#define S_FWD_TSN(c)		  { FWD, c, 0, NO_SID, 0, 0, 0 }
> +#define S_IFWD(c, s, u, m)	  { IFWD, c, u, s, m, 0, 0 }
> +#define S_RESTART		  { RESTART }	/* new tag and TSNs */
> +
> +static const struct test tests[] = {
> +	/* The middle of a skipped ordered message arrives after the
> +	 * FORWARD TSN. It is late, not a protocol violation. The first
> +	 * fragment is past the partial delivery point, so the skip aborts
> +	 * its partial delivery.
> +	 */
> +	{ .name = "late_ordered_data",
> +	  .steps = { S_DATA(0, F_B, 1, 0, FRAG), S_FWD(0, 1, 0),
> +		     S_DATA(2, 0, 1, 0, FRAG), S_DATA(1, F_B | F_E, 0, 0, LAST),
> +		     S_DATA(3, F_B | F_E, 1, 1, LAST) },
> +	  .reads = { FRAG, -LAST, -LAST }, .pd_aborts = 1 },
> +	{ .name = "late_ordered_idata", .intl = true,
> +	  .steps = { S_IDATA(0, F_B, 1, 0, 0, FRAG), S_IFWD(0, 1, 0, 0),
> +		     S_IDATA(2, 0, 1, 0, 2, FRAG),
> +		     S_IDATA(1, F_B | F_E, 0, 0, 0, LAST),
> +		     S_IDATA(3, F_B | F_E, 1, 1, 0, LAST) },
> +	  .reads = { FRAG, -LAST, -LAST }, .pd_aborts = 1 },
> +	/* Fragments of a skipped message that arrived before the FORWARD
> +	 * TSN, above its cumulative TSN, must go with the skip. Once the
> +	 * late ones move the cumulative TSN past them, nothing else frees
> +	 * them, and the next message can't start a partial delivery.
> +	 */
> +	{ .name = "early_ordered_data",
> +	  .steps = { S_DATA(3, 0, 1, 0, FRAG), S_FWD(1, 1, 0),
> +		     S_DATA(2, 0, 1, 0, FRAG), S_DATA(4, F_E, 1, 0, LAST),
> +		     S_DATA(5, F_B, 2, 0, FRAG), S_DATA(6, F_E, 2, 0, LAST) },
> +	  .reads = { FRAG, -LAST } },
> +	/* Late fragments of a skipped unordered message must be dropped,
> +	 * also after another message on the stream.
> +	 */
> +	{ .name = "late_unordered_idata", .intl = true,
> +	  .steps = { S_IDATA(0, F_U | F_B, 1, 0, 0, FRAG),
> +		     S_IFWD(0, 1, 1, 0),
> +		     S_IDATA(1, F_U | F_B | F_E, 1, 1, 0, LAST),
> +		     S_IDATA(2, F_U, 1, 0, 1, FRAG),
> +		     S_IDATA(3, F_U | F_E, 1, 0, 2, LAST) },
> +	  .reads = { FRAG, -LAST }, .pd_aborts = 1 },
> +	/* An older I-FORWARD-TSN arriving after a newer one doesn't make
> +	 * the receiver forget the newer skip: a late fragment of MID 5 is
> +	 * still dropped.
> +	 */
> +	{ .name = "unordered_skip_highest", .intl = true,
> +	  .steps = { S_IFWD(1, 1, 1, 5), S_IFWD(0, 1, 1, 3),
> +		     S_IDATA(2, F_U, 1, 5, 1, FRAG),
> +		     S_IDATA(3, F_U | F_B | F_E, 1, 6, 0, LAST) },
> +	  .reads = { -LAST } },
> +	/* The skip is still remembered just short of that distance. */
> +	{ .name = "unordered_skip_remembered", .intl = true,
> +	  .steps = { S_IFWD(0, 1, 1, 0),
> +		     S_IDATA(1, F_U | F_B | F_E, 1, (1U << 30) - 1, 0, LAST),
> +		     S_IDATA(2, F_U | F_E, 1, 0, 1, LAST) },
> +	  .reads = { -LAST } },
> +	/* A skipped unordered MID can be sent again 2^32 messages later,
> +	 * so the skip is forgotten once the stream is 2^30 messages past
> +	 * it, the shortest distance that does so.  MID 0 is then delivered,
> +	 * not dropped as a late fragment.
> +	 */
> +	{ .name = "unordered_skip_expires", .intl = true,
> +	  .steps = { S_IFWD(0, 1, 1, 0),
> +		     S_IDATA(1, F_U | F_B | F_E, 1, 1U << 30, 0, LAST),
> +		     S_IDATA(2, F_U | F_B | F_E, 1, 0, 0, LAST) },
> +	  .reads = { -LAST, -LAST } },
> +	/* A FORWARD TSN about an earlier message, sent twice, must not
> +	 * abort the partial delivery of a live one.
> +	 */
> +	{ .name = "fwdtsn_beside_live_pd",
> +	  .steps = { S_DATA(1, F_B, 1, 0, FRAG), S_DATA(2, 0, 1, 0, FRAG),
> +		     S_FWD(0, 0, 0), S_DATA(3, 0, 1, 0, FRAG), S_FWD(0, 0, 0),
> +		     S_DATA(4, F_E, 1, 0, LAST) },
> +	  .any_reads = 3 * FRAG + LAST },
> +	/* A FORWARD TSN that skips the rest of a message in partial
> +	 * delivery must abort it, once. An unordered message can only be
> +	 * skipped by TSN: this one names an abandoned message on another
> +	 * stream.
> +	 */
> +	{ .name = "fwdtsn_skips_unordered_pd",
> +	  .steps = { S_DATA(0, F_U | F_B, 1, 0, FRAG), S_FWD(2, 2, 0),
> +		     S_DATA(3, F_U | F_B | F_E, 1, 0, LAST) },
> +	  .reads = { FRAG, -LAST }, .pd_aborts = 1 },
> +	/* A sender that frees the unsent rest of an abandoned message
> +	 * without TSNs skips it up to the last fragment it sent. The next
> +	 * TSN is then the first fragment of the next message.
> +	 */
> +	{ .name = "fwdtsn_reaches_unordered_pd",
> +	  .steps = { S_DATA(0, F_U | F_B, 1, 0, FRAG), S_FWD_TSN(0),
> +		     S_DATA(1, F_U | F_B, 1, 0, FRAG),
> +		     S_DATA(2, F_U | F_E, 1, 0, LAST) },
> +	  .reads = { FRAG, FRAG, -LAST }, .pd_aborts = 1 },
> +	/* The same when more than one fragment was handed over: the
> +	 * cumulative TSN reaches the first one, and the rest was freed.
> +	 */
> +	{ .name = "fwdtsn_reaches_pd_start",
> +	  .steps = { S_DATA(0, F_U | F_B, 1, 0, FRAG),
> +		     S_DATA(1, F_U, 1, 0, FRAG), S_FWD_TSN(0),
> +		     S_DATA(2, F_U | F_B | F_E, 1, 0, LAST) },
> +	  .reads = { FRAG, FRAG, -LAST }, .pd_aborts = 1 },
> +	/* An ordered one is skipped by TSN and named. */
> +	{ .name = "fwdtsn_skips_ordered_pd",
> +	  .steps = { S_DATA(0, F_B, 1, 0, FRAG), S_FWD(1, 1, 0),
> +		     S_DATA(2, F_B | F_E, 1, 1, LAST) },
> +	  .reads = { FRAG, -LAST }, .pd_aborts = 1 },
> +	/* The same when the FORWARD TSN reaches only the first of the
> +	 * fragments handed over.
> +	 */
> +	{ .name = "fwdtsn_names_ordered_pd",
> +	  .steps = { S_DATA(0, F_B, 1, 0, FRAG), S_DATA(1, 0, 1, 0, FRAG),
> +		     S_FWD(0, 1, 0), S_DATA(2, F_B | F_E, 1, 1, LAST) },
> +	  .reads = { FRAG, FRAG, -LAST }, .pd_aborts = 1 },
> +	/* A peer can also name the message without its cumulative TSN
> +	 * reaching it, against RFC 3758. Partial delivery must still end,
> +	 * or the next message waits behind it.
> +	 */
> +	{ .name = "fwdtsn_names_pd_only",
> +	  .steps = { S_DATA(0, F_B | F_E, 2, 0, LAST),
> +		     S_DATA(1, F_B, 1, 0, FRAG), S_FWD(0, 1, 0),
> +		     S_DATA(2, F_B | F_E, 1, 1, LAST) },
> +	  .reads = { -LAST, FRAG, -LAST }, .pd_aborts = 1 },
> +	/* Partial delivery of SSN 1 must wait for SSN 0, here a whole
> +	 * message that fills the gap below it.
> +	 */
> +	{ .name = "pd_waits_for_whole",
> +	  .steps = { S_DATA(1, F_B, 1, 1, FRAG),
> +		     S_DATA(0, F_B | F_E, 1, 0, LAST),
> +		     S_DATA(2, 0, 1, 1, FRAG), S_DATA(3, F_E, 1, 1, LAST) },
> +	  .reads = { -LAST, 2 * FRAG, -LAST } },
> +	/* The same when the message below is fragmented: it can't be
> +	 * reassembled during partial delivery.
> +	 */
> +	{ .name = "pd_waits_for_fragmented",
> +	  .steps = { S_DATA(2, F_B, 1, 1, FRAG), S_DATA(0, F_B, 1, 0, FRAG),
> +		     S_DATA(1, F_E, 1, 0, LAST), S_DATA(3, F_E, 1, 1, LAST) },
> +	  .reads = { -(FRAG + LAST), -(FRAG + LAST) } },
> +	{ .name = "pd_other_stream",
> +	  .steps = { S_DATA(1, F_B, 2, 0, FRAG), S_DATA(2, F_E, 2, 0, LAST),
> +		     S_DATA(0, F_B | F_E, 1, 0, LAST) },
> +	  .reads = { -(FRAG + LAST), -LAST } },
> +	{ .name = "pd_unordered",
> +	  .steps = { S_DATA(1, F_U | F_B, 1, 0, FRAG),
> +		     S_DATA(2, F_U | F_E, 1, 0, LAST),
> +		     S_DATA(0, F_B | F_E, 1, 0, LAST) },
> +	  .reads = { -(FRAG + LAST), -LAST } },
> +	{ .name = "pd_after_fwdtsn",
> +	  .steps = { S_DATA(1, F_B, 1, 1, FRAG), S_FWD(0, 1, 0),
> +		     S_DATA(2, 0, 1, 1, FRAG), S_DATA(3, F_E, 1, 1, LAST) },
> +	  .reads = { 2 * FRAG, -LAST } },
> +	/* A message with a later SSN must not be handed over first. */
> +	{ .name = "pd_ssn_ahead",
> +	  .steps = { S_DATA(0, F_B, 1, 1, FRAG), S_DATA(1, 0, 1, 1, FRAG),
> +		     S_DATA(3, F_B | F_E, 1, 0, LAST),
> +		     S_DATA(2, F_E, 1, 1, LAST) },
> +	  .reads = { -LAST, -(2 * FRAG + LAST) } },
> +	/* Partial delivery must go on once a whole message fills the gap
> +	 * before it.
> +	 */
> +	{ .name = "pd_after_gap",
> +	  .steps = { S_DATA(1, F_B, 2, 0, FRAG),
> +		     S_DATA(0, F_B | F_E, 1, 0, LAST),
> +		     S_DATA(2, 0, 2, 0, FRAG), S_DATA(3, F_E, 2, 0, LAST) },
> +	  .reads = { -LAST, 2 * FRAG, -LAST } },
> +	/* A whole fragmented message that a FORWARD TSN releases from the
> +	 * ordering lobby must wait for the partial delivery on another
> +	 * stream, not be read as its end.
> +	 */
> +	{ .name = "pd_lobby_reaped",
> +	  .steps = { S_DATA(0, F_B, 2, 1, LAST), S_DATA(1, F_E, 2, 1, LAST),
> +		     S_DATA(2, F_B, 1, 0, FRAG), S_FWD(1, 2, 0),
> +		     S_DATA(3, F_E, 1, 0, LAST) },
> +	  .reads = { FRAG, -LAST, -(2 * LAST) } },
> +	/* Messages that waited in the lobby during partial delivery go
> +	 * first when it ends, in order.
> +	 */
> +	{ .name = "pd_lobby_first",
> +	  .steps = { S_DATA(0, F_B, 1, 0, FRAG),
> +		     S_DATA(3, F_B | F_E, 2, 0, LAST),
> +		     S_DATA(4, F_B, 2, 1, FRAG), S_DATA(5, F_E, 2, 1, LAST),
> +		     S_DATA(1, 0, 1, 0, FRAG), S_DATA(2, F_E, 1, 0, LAST) },
> +	  .reads = { FRAG, FRAG, -LAST, -LAST, -(FRAG + LAST) } },
> +	/* A restart frees the rest of the message in partial delivery.
> +	 * Messages after it, whole or fragmented, must not wait for it.
> +	 */
> +	{ .name = "restart_ends_pd",
> +	  .steps = { S_DATA(0, F_B, 1, 0, FRAG), S_RESTART,
> +		     S_DATA(0, F_B | F_E, 1, 0, LAST),
> +		     S_DATA(1, F_B, 1, 1, FRAG), S_DATA(2, F_E, 1, 1, LAST) },
> +	  .reads = { FRAG, -LAST, FRAG, -LAST }, .pd_aborts = 1 },
> +	{ .name = "restart_ends_pd_idata", .intl = true,
> +	  .steps = { S_IDATA(0, F_B, 1, 0, 0, FRAG), S_RESTART,
> +		     S_IDATA(0, F_B | F_E, 1, 0, 0, LAST),
> +		     S_IDATA(1, F_B, 1, 1, 0, FRAG),
> +		     S_IDATA(2, F_E, 1, 1, 0, LAST) },
> +	  .reads = { FRAG, -LAST, FRAG, -LAST }, .pd_aborts = 1 },
> +};
> +
> +static const struct test *t;
> +
> +static int pkt_fd, ifindex;
> +static uint8_t peer_mac[ETH_ALEN];
> +static uint8_t srv_mac[ETH_ALEN];
> +static uint32_t srv_tag;
> +static uint32_t peer_tag = PEER_TAG;
> +static uint32_t peer_tsn = PEER_TSN;	/* step TSNs count from here */
> +static int aborts;
> +
> +struct reads {
> +	int len[MAX_READS];
> +	int n;
> +	int bytes;
> +	bool eor;		/* the last read ended a message */
> +	int pd_aborts;
> +	int pd_bad;		/* other partial delivery events */
> +};
> +
> +static void die(const char *what)
> +{
> +	fprintf(stderr, "%s: %s\n", what, strerror(errno));
> +	exit(KSFT_FAIL);
> +}
> +
> +static uint32_t crc32c(const uint8_t *p, size_t len)
> +{
> +	uint32_t crc = ~0U;
> +	int i;
> +
> +	while (len--) {
> +		crc ^= *p++;
> +		for (i = 0; i < 8; i++)
> +			crc = crc & 1 ? (crc >> 1) ^ 0x82f63b78 : crc >> 1;
> +	}
> +	return ~crc;
> +}
> +
> +static uint16_t ip_csum(const void *buf, int len)
> +{
> +	const uint16_t *p = buf;
> +	uint32_t sum = 0;
> +
> +	for (; len > 1; len -= 2)
> +		sum += *p++;
> +	while (sum >> 16)
> +		sum = (sum & 0xffff) + (sum >> 16);
> +	return ~sum;
> +}
> +
> +static void put16(uint8_t *p, uint16_t v)
> +{
> +	v = htons(v);
> +	memcpy(p, &v, 2);
> +}
> +
> +static void put32(uint8_t *p, uint32_t v)
> +{
> +	v = htonl(v);
> +	memcpy(p, &v, 4);
> +}
> +
> +static uint16_t get16(const uint8_t *p)
> +{
> +	uint16_t v;
> +
> +	memcpy(&v, p, 2);
> +	return ntohs(v);
> +}
> +
> +static uint32_t get32(const uint8_t *p)
> +{
> +	uint32_t v;
> +
> +	memcpy(&v, p, 4);
> +	return ntohl(v);
> +}
> +
> +/* Send one SCTP packet carrying @len bytes of chunks, padded already. */
> +static void send_pkt(uint32_t tag, const uint8_t *chunks, size_t len)
> +{
> +	uint8_t buf[ETH_HLEN + 20 + 12 + 2048] = {};
> +	struct sockaddr_ll sll = {
> +		.sll_family = AF_PACKET,
> +		.sll_ifindex = ifindex,
> +		.sll_halen = ETH_ALEN,
> +	};
> +	uint8_t *ip = buf + ETH_HLEN;
> +	uint8_t *sh = ip + 20;
> +
> +	if (len > sizeof(buf) - (sh + 12 - buf))
> +		die("chunk too long");
> +	memcpy(buf, srv_mac, ETH_ALEN);
> +	memcpy(buf + ETH_ALEN, peer_mac, ETH_ALEN);
> +	put16(buf + 2 * ETH_ALEN, ETH_P_IP);
> +
> +	ip[0] = 0x45;
> +	put16(ip + 2, 20 + 12 + len);
> +	ip[6] = 0x40;		/* DF */
> +	ip[8] = 64;
> +	ip[9] = IPPROTO_SCTP;
> +	inet_pton(AF_INET, PEER_ADDR, ip + 12);
> +	inet_pton(AF_INET, SRV_ADDR, ip + 16);
> +	memcpy(ip + 10, &(uint16_t){ ip_csum(ip, 20) }, 2);
> +
> +	put16(sh, PEER_PORT);
> +	put16(sh + 2, SRV_PORT);
> +	put32(sh + 4, tag);
> +	memcpy(sh + 12, chunks, len);
> +	/* The CRC32c is stored little endian. */
> +	memcpy(sh + 8, &(uint32_t){ htole32(crc32c(sh, 12 + len)) }, 4);
> +
> +	memcpy(sll.sll_addr, srv_mac, ETH_ALEN);
> +	if (sendto(pkt_fd, buf, sh + 12 + len - buf, 0,
> +		   (struct sockaddr *)&sll, sizeof(sll)) < 0)
> +		die("sendto");
> +}
> +
> +/* Receive the chunks of one SCTP packet from the receiver, or return 0
> + * once @ms pass without one.
> + */
> +static int recv_pkt(uint8_t *chunks, size_t size, int ms)
> +{
> +	struct pollfd pfd = { .fd = pkt_fd, .events = POLLIN };
> +	uint8_t buf[ETH_HLEN + 20 + 12 + 4096];
> +
> +	while (poll(&pfd, 1, ms) > 0) {
> +		uint8_t *ip = buf + ETH_HLEN;
> +		struct sockaddr_ll sll;
> +		socklen_t slen = sizeof(sll);
> +		ssize_t n;
> +		int ihl, len;
> +
> +		n = recvfrom(pkt_fd, buf, sizeof(buf), 0,
> +			     (struct sockaddr *)&sll, &slen);
> +		/* Skip the peer's own packets. */
> +		if (n < ETH_HLEN + 20 + 12 ||
> +		    sll.sll_pkttype == PACKET_OUTGOING ||
> +		    get16(buf + 2 * ETH_ALEN) != ETH_P_IP ||
> +		    ip[9] != IPPROTO_SCTP)
> +			continue;
> +		ihl = (ip[0] & 0xf) * 4;
> +		len = n - ETH_HLEN - ihl - 12;
> +		if (len < 0 || (size_t)len > size)
> +			continue;
> +		memcpy(chunks, ip + ihl + 12, len);
> +		return len;
> +	}
> +	return 0;
> +}
> +
> +/* Count any ABORT among the chunks the receiver sent. */
> +static void note_chunks(const uint8_t *c, int len)
> +{
> +	int off = 0;
> +
> +	while (off + 4 <= len) {
> +		int clen = get16(c + off + 2);
> +
> +		if (clen < 4)
> +			break;
> +		if (c[off] == CHUNK_ABORT) {
> +			printf("receiver sent an ABORT\n");
> +			aborts++;
> +		}
> +		off += (clen + 3) & ~3;
> +	}
> +}
> +
> +static int pad4(int len)
> +{
> +	return (len + 3) & ~3;
> +}
> +
> +static bool handshake(void);
> +
> +static void send_step(const struct step *s)
> +{
> +	uint8_t c[2048];
> +	int len = 0;
> +
> +	memset(c, 0x5a, sizeof(c));
> +	switch (s->type) {
> +	case STEP_END:
> +		return;
> +	case RESTART:
> +		/* A new INIT tag makes the COOKIE ECHO a restart. */
> +		peer_tag++;
> +		peer_tsn += 0x10000;
> +		if (!handshake())
> +			die("restart");
> +		return;
> +	case DATA:
> +		len = 16 + s->len;
> +		c[0] = CHUNK_DATA;
> +		c[1] = s->flags;
> +		put16(c + 2, len);
> +		put32(c + 4, peer_tsn + s->tsn);
> +		put16(c + 8, s->sid);
> +		put16(c + 10, s->seq);
> +		put32(c + 12, 0);
> +		break;
> +	case IDATA:
> +		len = 20 + s->len;
> +		c[0] = CHUNK_IDATA;
> +		c[1] = s->flags;
> +		put16(c + 2, len);
> +		put32(c + 4, peer_tsn + s->tsn);
> +		put16(c + 8, s->sid);
> +		put16(c + 10, 0);
> +		put32(c + 12, s->seq);
> +		/* The PPID in a first fragment, the FSN in the others. */
> +		put32(c + 16, s->fsn);
> +		break;
> +	case FWD:
> +		len = s->sid == NO_SID ? 8 : 12;
> +		c[0] = CHUNK_FWD;
> +		c[1] = 0;
> +		put16(c + 2, len);
> +		put32(c + 4, peer_tsn + s->tsn);
> +		if (s->sid != NO_SID) {
> +			put16(c + 8, s->sid);
> +			put16(c + 10, s->seq);
> +		}
> +		break;
> +	case IFWD:
> +		len = 16;
> +		c[0] = CHUNK_IFWD;
> +		c[1] = 0;
> +		put16(c + 2, len);
> +		put32(c + 4, peer_tsn + s->tsn);
> +		put16(c + 8, s->sid);
> +		put16(c + 10, s->flags ? 1 : 0);
> +		put32(c + 12, s->seq);
> +		break;
> +	}
> +	memset(c + len, 0, pad4(len) - len);
> +	send_pkt(srv_tag, c, pad4(len));
> +}
> +
> +/* Every partial delivery here is on stream 1. Without I-DATA, the event
> + * always says stream 0.
> + */
> +static void note_pdapi(const struct sctp_pdapi_event *pe, struct reads *r)
> +{
> +	if (pe->pdapi_indication != SCTP_PARTIAL_DELIVERY_ABORTED ||
> +	    (t->intl && pe->pdapi_stream != 1)) {
> +		printf("unexpected partial delivery event %u on stream %u\n",
> +		       pe->pdapi_indication, pe->pdapi_stream);
> +		r->pd_bad++;
> +		return;
> +	}
> +	printf("partial delivery aborted\n");
> +	r->pd_aborts++;
> +}
> +
> +/* Bytes the receiver still holds for the association: unread, or kept in
> + * its reassembly and ordering queues.
> + */
> +static long assoc_rx_queue(void)
> +{
> +	/* 7 columns, TX_QUEUE, RX_QUEUE, UID, INODE, LPORT */
> +	const char *fmt = "%*s %*s %*s %*s %*s %*s %*s %*u %lu %*s %*s %d";
> +	unsigned long rxq;
> +	char line[512];
> +	long ret = -1;
> +	FILE *f;
> +	int lport;
> +
> +	f = fopen("/proc/net/sctp/assocs", "r");
> +	if (!f)
> +		return -1;
> +	while (fgets(line, sizeof(line), f)) {
> +		if (sscanf(line, fmt, &rxq, &lport) == 2 && lport == SRV_PORT)
> +			ret = rxq;
> +	}
> +	fclose(f);
> +	return ret;
> +}
> +
> +/* Read everything the receiver has, then note what it sent the peer. */
> +static void drain(int rfd, struct reads *r)
> +{
> +	static uint8_t buf[1 << 16];
> +	uint8_t c[4096];
> +	int n;
> +
> +	usleep(STEP_MS * 1000);
> +	for (;;) {
> +		struct iovec iov = { buf, sizeof(buf) };
> +		struct msghdr msg = { .msg_iov = &iov, .msg_iovlen = 1 };
> +		ssize_t len = recvmsg(rfd, &msg, MSG_DONTWAIT);
> +
> +		if (len < 0)
> +			break;
> +		if (msg.msg_flags & MSG_NOTIFICATION) {
> +			union sctp_notification *sn = (void *)buf;
> +
> +			if (sn->sn_header.sn_type ==
> +			    SCTP_PARTIAL_DELIVERY_EVENT)
> +				note_pdapi(&sn->sn_pdapi_event, r);
> +			continue;
> +		}
> +		if (r->n < MAX_READS)
> +			r->len[r->n] = msg.msg_flags & MSG_EOR ? -len : len;
> +		r->n++;
> +		r->bytes += len;
> +		r->eor = msg.msg_flags & MSG_EOR;
> +	}
> +	while ((n = recv_pkt(c, sizeof(c), 1)) > 0)
> +		note_chunks(c, n);
> +}
> +
> +static int receiver_socket(void)
> +{
> +	struct sockaddr_in sin = {
> +		.sin_family = AF_INET,
> +		.sin_port = htons(SRV_PORT),
> +	};
> +	struct sctp_assoc_value av = {
> +		.assoc_id = SCTP_FUTURE_ASSOC,
> +		.assoc_value = t->intl,
> +	};
> +	struct sctp_paddrparams pp = {
> +		.spp_assoc_id = SCTP_FUTURE_ASSOC,
> +		.spp_flags = SPP_HB_DISABLE,
> +	};
> +	struct sctp_event ev = {
> +		.se_assoc_id = SCTP_FUTURE_ASSOC,
> +		.se_type = SCTP_PARTIAL_DELIVERY_EVENT,
> +		.se_on = 1,
> +	};
> +	struct linger lin = { .l_onoff = 1, .l_linger = 0 };
> +	int fd, val;
> +
> +	fd = socket(AF_INET, SOCK_SEQPACKET, IPPROTO_SCTP);
> +	if (fd < 0) {
> +		perror("socket");
> +		exit(errno == EPROTONOSUPPORT ? KSFT_SKIP : KSFT_FAIL);
> +	}
> +	val = 2;
> +	if (setsockopt(fd, SOL_SCTP, SCTP_FRAGMENT_INTERLEAVE, &val,
> +		       sizeof(val)))
> +		die("SCTP_FRAGMENT_INTERLEAVE");
> +	if (setsockopt(fd, SOL_SCTP, SCTP_INTERLEAVING_SUPPORTED, &av,
> +		       sizeof(av))) {
> +		perror("SCTP_INTERLEAVING_SUPPORTED");
> +		exit(KSFT_FAIL);
> +	}
> +	val = PD_POINT;
> +	if (setsockopt(fd, SOL_SCTP, SCTP_PARTIAL_DELIVERY_POINT, &val,
> +		       sizeof(val)))
> +		die("SCTP_PARTIAL_DELIVERY_POINT");
> +	if (setsockopt(fd, SOL_SCTP, SCTP_PEER_ADDR_PARAMS, &pp, sizeof(pp)))
> +		die("SCTP_PEER_ADDR_PARAMS");
> +	if (setsockopt(fd, SOL_SCTP, SCTP_EVENT, &ev, sizeof(ev)))
> +		die("SCTP_EVENT");
> +	val = 1 << 20;
> +	setsockopt(fd, SOL_SOCKET, SO_RCVBUF, &val, sizeof(val));
> +	/* The peer never answers a SHUTDOWN, so end with an ABORT instead. */
> +	if (setsockopt(fd, SOL_SOCKET, SO_LINGER, &lin, sizeof(lin)))
> +		die("SO_LINGER");
> +	inet_pton(AF_INET, SRV_ADDR, &sin.sin_addr);
> +	if (bind(fd, (struct sockaddr *)&sin, sizeof(sin)) || listen(fd, 1))
> +		die("bind/listen");
> +	return fd;
> +}
> +
> +/* Wait for a packet from the receiver whose first chunk is @type. */
> +static int expect_chunk(uint8_t type, uint8_t *c, size_t size)
> +{
> +	int n, tries;
> +
> +	for (tries = 0; tries < 10; tries++) {
> +		n = recv_pkt(c, size, 500);
> +		if (n >= 4 && c[0] == type)
> +			return n;
> +	}
> +	printf("no chunk of type %u from the receiver\n", type);
> +	return -1;
> +}
> +
> +/* INIT, INIT ACK, COOKIE ECHO, COOKIE ACK. */
> +static bool handshake(void)
> +{
> +	uint8_t c[2048];
> +	int n, off, len;
> +
> +	memset(c, 0, sizeof(c));
> +	c[0] = CHUNK_INIT;
> +	put32(c + 4, peer_tag);
> +	put32(c + 8, 1 << 20);		/* a_rwnd */
> +	put16(c + 12, 4);		/* outbound streams */
> +	put16(c + 14, 4);		/* inbound streams */
> +	put32(c + 16, peer_tsn);
> +	off = 20;
> +	put16(c + off, 0xc000);		/* Forward-TSN-Supported */
> +	put16(c + off + 2, 4);
> +	off += 4;
> +	/* Supported Extensions */
> +	put16(c + off, 0x8008);
> +	c[off + 4] = CHUNK_FWD;
> +	len = 5;
> +	if (t->intl) {
> +		c[off + 5] = CHUNK_IDATA;
> +		c[off + 6] = CHUNK_IFWD;
> +		len = 7;
> +	}
> +	put16(c + off + 2, len);
> +	off += pad4(len);
> +	put16(c + 2, off);
> +	send_pkt(0, c, off);
> +
> +	n = expect_chunk(CHUNK_INIT_ACK, c, sizeof(c));
> +	if (n < 20)
> +		return false;
> +	srv_tag = get32(c + 4);
> +	len = get16(c + 2);
> +	for (off = 20; off + 4 <= len && off + 4 <= n;
> +	     off += pad4(get16(c + off + 2))) {
> +		int plen = get16(c + off + 2);
> +
> +		if (plen < 4 || off + plen > n)
> +			break;
> +		if (get16(c + off) == 7) {	/* State Cookie */
> +			uint8_t echo[2048];
> +
> +			if (pad4(plen) > (int)sizeof(echo))
> +				break;
> +			echo[0] = CHUNK_COOKIE;
> +			echo[1] = 0;
> +			put16(echo + 2, plen);
> +			memcpy(echo + 4, c + off + 4, plen - 4);
> +			memset(echo + plen, 0, pad4(plen) - plen);
> +			send_pkt(srv_tag, echo, pad4(plen));
> +			return expect_chunk(CHUNK_COOKIE_ACK, c,
> +					    sizeof(c)) > 0;
> +		}
> +	}
> +	printf("no State Cookie in the INIT ACK\n");
> +	return false;
> +}
> +
> +/* Open the packet socket on veth0 in @netns. */
> +static void peer_socket(const char *netns)
> +{
> +	struct sockaddr_ll sll = {
> +		.sll_family = AF_PACKET,
> +		.sll_protocol = htons(ETH_P_IP),
> +	};
> +	int self, other, fd;
> +	struct ifreq ifr = {};
> +	char path[256];
> +
> +	snprintf(path, sizeof(path), "/run/netns/%s", netns);
> +	self = open("/proc/self/ns/net", O_RDONLY);
> +	other = open(path, O_RDONLY);
> +	if (self < 0 || other < 0)
> +		die("open netns");
> +	if (setns(other, CLONE_NEWNET))
> +		die("setns");
> +
> +	pkt_fd = socket(AF_PACKET, SOCK_RAW, htons(ETH_P_IP));
> +	if (pkt_fd < 0)
> +		die("AF_PACKET socket");
> +	strcpy(ifr.ifr_name, "veth0");
> +	if (ioctl(pkt_fd, SIOCGIFINDEX, &ifr))
> +		die("SIOCGIFINDEX");
> +	ifindex = ifr.ifr_ifindex;
> +	if (ioctl(pkt_fd, SIOCGIFHWADDR, &ifr))
> +		die("SIOCGIFHWADDR");
> +	memcpy(peer_mac, ifr.ifr_hwaddr.sa_data, ETH_ALEN);
> +	sll.sll_ifindex = ifindex;
> +	if (bind(pkt_fd, (struct sockaddr *)&sll, sizeof(sll)))
> +		die("bind AF_PACKET");
> +
> +	if (setns(self, CLONE_NEWNET))
> +		die("setns");
> +	close(other);
> +	close(self);
> +
> +	/* The receiver's MAC, from veth0 in this namespace. */
> +	fd = socket(AF_INET, SOCK_DGRAM, 0);
> +	strcpy(ifr.ifr_name, "veth0");
> +	if (fd < 0 || ioctl(fd, SIOCGIFHWADDR, &ifr))
> +		die("receiver SIOCGIFHWADDR");
> +	memcpy(srv_mac, ifr.ifr_hwaddr.sa_data, ETH_ALEN);
> +	close(fd);
> +}
> +
> +static bool check_reads(const struct reads *r)
> +{
> +	int i, n = 0;
> +
> +	if (t->any_reads) {
> +		if (r->bytes == t->any_reads && r->eor)
> +			return true;
> +		printf("read %d bytes%s, expected %d ending a message\n",
> +		       r->bytes, r->eor ? " ending a message" : "",
> +		       t->any_reads);
> +		return false;
> +	}
> +	while (n < MAX_READS && t->reads[n])
> +		n++;
> +	if (r->n == n && !memcmp(r->len, t->reads, n * sizeof(int)))
> +		return true;
> +	printf("reads:");
> +	for (i = 0; i < r->n && i < MAX_READS; i++)
> +		printf(" %d", r->len[i]);
> +	printf(", expected:");
> +	for (i = 0; i < n; i++)
> +		printf(" %d", t->reads[i]);
> +	printf("\n");
> +	return false;
> +}
> +
> +int main(int argc, char **argv)
> +{
> +	struct reads r = {};
> +	int i, rfd;
> +	long rxq;
> +	bool ok;
> +
> +	if (argc != 3) {
> +		fprintf(stderr, "usage: %s <peer netns> <test>\n", argv[0]);
> +		return KSFT_FAIL;
> +	}
> +	for (i = 0; i < (int)ARRAY_SIZE(tests); i++)
> +		if (!strcmp(argv[2], tests[i].name))
> +			t = &tests[i];
> +	if (!t) {
> +		fprintf(stderr, "unknown test %s\n", argv[2]);
> +		return KSFT_FAIL;
> +	}
> +
> +	rfd = receiver_socket();
> +	peer_socket(argv[1]);
> +	if (!handshake())
> +		return KSFT_FAIL;
> +	drain(rfd, &r);
> +
> +	for (i = 0; i < MAX_STEPS && t->steps[i].type != STEP_END; i++) {
> +		send_step(&t->steps[i]);
> +		drain(rfd, &r);
> +	}
> +
> +	ok = check_reads(&r);
> +	if (aborts)
> +		ok = false;
> +	if (r.pd_aborts != t->pd_aborts || r.pd_bad) {
> +		printf("%d partial delivery aborts, expected %d\n",
> +		       r.pd_aborts, t->pd_aborts);
> +		ok = false;
> +	}
> +	rxq = assoc_rx_queue();
> +	if (rxq != 0) {
> +		printf("receiver holds %ld bytes\n", rxq);
> +		ok = false;
> +	}
> +	return ok ? KSFT_PASS : KSFT_FAIL;
> +}

[Severity: Low]
Is it safe for ip_csum() in sctp_inject.c to read the header through a
uint16_t pointer?

The only caller, send_pkt(), passes ip, which points into a byte array
on the stack:

	uint8_t buf[ETH_HLEN + 20 + 12 + 2048] = {};
	uint8_t *ip = buf + ETH_HLEN;

Nothing guarantees that buf is 2-byte aligned, so *p++ can be a
misaligned load, which may trap on strict-alignment architectures and
would be reported by UBSan.

Reading a uint8_t array through a uint16_t lvalue also breaks the strict
aliasing rules. Unlike the kernel proper, this is built at -O2 without
-fno-strict-aliasing, see CFLAGS in tools/testing/selftests/net/Makefile.

Compilers usually align a large stack array well enough, so this is
unlikely to show up on common builds. But put16(), get16(), put32() and
get32() right below already use memcpy() for such accesses.

Could ip_csum() walk a const uint8_t pointer and load each 16-bit word
with memcpy() as well?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226231437.304988-1-austin.linux%40gmail.com
