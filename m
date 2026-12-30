Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644349;
	b=O/o6aRhcNG0Ynkq4Aao81JAsHwUgvKHdW1w3sgoe3j6Mo28ZrGg71Sae8918aqaGZbDU
	 OmL6VNr136nWAguAB28T9qtWnoHjeDX2opOtAtxr8kuMxch0CBKSSjOstVnnXz3pXzTbv
	 alm4iobYyLU2jwE0tIuEZlrmq3OqeCyvz8UOyQGz8+pX81YQRwgwnw5hodjddC+a9Uu1Y
	 vY8K7Cjjuzl6vqZfgeKsPiMDUHGusdV8KtwqP65+l2b/tq/R8FRYcyR5uFSk0idxTj2lb
	 QObRBY4yddHZmk+mWOz8LOYzLd094Zo9C6IHxqtcoNuTd/rCLMWl8gPxsyexwvInEkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644349;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xQVgNd0W6gxDZl7NTtBJw9CFdNRDsQnL71o1osfb5aU=;
	b=H3yC7ZAmf7HleOTy34MPpS7qp8xa7dehhC2yUjqlhqDGsb0keIBe881QLIaGNO+PUNsz
	 41Ac/+dR/FlveIJoIApOWh1qrZC7sfs5Yxd1m2oNiFhvE92QBPew4TV7+YXGfQs13khwa
	 ifu1LMjc5tjysDoqzBmxuV9G9GPnoWkyM0fgrqwEtywh6+e0ILqsOpECaXBKl3U3kbmBt
	 5gp1XAJMnDM9D7bg5bjz70qH9jdNfdvNduOUES9r5+RKNCI+u91qNwuuFWbcGeyyFTETv
	 dslBhbI6m4pCz/v4iHq421apzeCOuBc8frgrqmt8J7gZpo6tCOrVNfAci2pabCtIZZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VR4+C/vC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11149606A68B;
	Wed, 30 Dec 2026 15:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VR4+C/vC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7B981F000DA;
	Wed, 30 Dec 2026 15:25:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644348;
	bh=xQVgNd0W6gxDZl7NTtBJw9CFdNRDsQnL71o1osfb5aU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VR4+C/vCEJKuIAyfwzJLxz8DaxzR4wxLnN1DaryVxVs4TsBADu5aVlNj0ngf3B8wZ
	 WTCv5AlBK0X0ZPCJq7XELYvUo5CXIbHc5L3ceTKfnD26PS5docd84+F9eozH+WfBD3
	 HNGFpwbycXsT95orLJF9hpEtOoP7Awsl9uHTYmPQmRmmpdUFmKcOyHV/pEubAKK6CE
	 jeOTB9Oz5FFoBACcCWatUaYseVnn1s/yat58PuhNBQ44Y9A99pcW2hiGKJX0nPMH8Y
	 6VcsMzWAcmG5W/k1LKZyMJo0X0N2J15ZEDMTlFXP43Rt1LJ1znUR3YTGlQMOpV/nUN
	 Hs16ZTBVKQz6A==
Subject: Re: [PATCH net 2/2] selftests: net: sctp: test a peer restart in
 SHUTDOWN-RECEIVED state
From: netdev-bot+sashiko@kernel.org
To: w453y.me@gmail.com
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, netdev@vger.kernel.org,
 linux-sctp@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, tahiliani@nitk.edu.in
Date: Wed, 30 Dec 2026 15:25:47 +0000
Message-ID: <179864434753.2435140.13427024405813076352@kernel.org>
In-Reply-To: <20261227172253.4105668-3-w453y.me@gmail.com>
References: <20261227172253.4105668-3-w453y.me@gmail.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In tools/testing/selftests/net/sctp_restart.c, main() reduces
  the final recv() result to `up = n < 0 && errno == EAGAIN` (line 170).
- [Medium] In `open` mode, main() in
  tools/testing/selftests/net/sctp_restart.c checks only that recv() on…
- [Low] In tools/testing/selftests/net/sctp_restart.c, main() opens
  /proc/self/ns/net into `srv_ns` (line 119), but the descriptor is used…
- [Low] selftests: net: sctp_restart.sh fails instead of skipping without
  netem qdisc
- [Low] selftests: net: sctp_restart.sh run_helper() turns setup_ns()
  skip into fail

--

selftests: net: sctp: test a peer restart in SHUTDOWN-RECEIVED state

This commit adds a selftest that restarts an SCTP client while the server's
association is in SHUTDOWN-RECEIVED state. It expects the association to be
shut down if the server closed its socket or shut it down for sending, and to
stay up if the socket is still open. netem is used to drop the server's data
and the client's ABORT.

> diff --git a/tools/testing/selftests/net/sctp_restart.c b/tools/testing/selftests/net/sctp_restart.c
> new file mode 100644
> index 0000000000000..6b47227d5de8d
> --- /dev/null
> +++ b/tools/testing/selftests/net/sctp_restart.c
> @@ -0,0 +1,177 @@

[ ... ]

> +int main(int argc, char **argv)
> +{
> +	struct linger abort_on_close = { .l_onoff = 1 };
> +	int lfd, sfd, cfd, srv_ns, cli_ns;

[ ... ]

> +	want_up = !strcmp(mode, "open");
> +
> +	srv_ns = open("/proc/self/ns/net", O_RDONLY);
> +	snprintf(path, sizeof(path), "/run/netns/%s", cli);
> +	cli_ns = open(path, O_RDONLY);
> +	if (srv_ns < 0 || cli_ns < 0)
> +		die("open netns");

[Severity: Low]
This isn't a bug, but is srv_ns needed in main() of sctp_restart.c?

It is opened here and only used in the srv_ns < 0 check. The only setns()
call in the helper moves to the client netns:

	if (setns(cli_ns, CLONE_NEWNET))
		die("setns");

and nothing switches back afterwards.

Could srv_ns and its open() be removed, or was a return to the server netns
intended?

> +
> +	lfd = sctp_socket(SRV_ADDR, SRV_PORT);
> +	if (listen(lfd, 1))
> +		die("listen");

[ ... ]

> +	cfd = sctp_socket(CLI_ADDR, CLI_PORT);
> +	do_connect(cfd);
> +	n = recv(cfd, buf, sizeof(buf), 0);

[Severity: Medium]
In open mode, does this recv() in main() of sctp_restart.c show that the
original association was restarted and went back to ESTABLISHED?

The verdict only depends on the new client socket timing out after two
seconds. The server's accepted socket, sfd, is not checked after the
reconnect, and the listener lfd stays open for the whole test.

If the old server association had been destroyed before the reconnect,
__sctp_rcv_lookup() would find no association and the receive path would fall
back to __sctp_rcv_lookup_endpoint(), which matches the listener.

Wouldn't the second connect() then create a new association, with recv()
timing out in the same way?

The result also looks the same if the server replies with a COOKIE_ACK but
leaves the association in SHUTDOWN_RECEIVED, without the transition done in
sctp_sf_do_dupcook_a():

	sctp_add_cmd_sf(commands, SCTP_CMD_NEW_STATE,
			SCTP_STATE(SCTP_STATE_ESTABLISHED));

Both cases would be reported as "restart on an open socket stays up".

Could the helper call getsockopt(sfd, SOL_SCTP, SCTP_STATUS, ...) after the
reconnect and require sstat_state == SCTP_ESTABLISHED? The same call before
the restart could confirm the SCTP_SHUTDOWN_RECEIVED precondition.

> +	up = n < 0 && errno == EAGAIN;
> +	if (up != want_up) {
> +		fprintf(stderr, "%s: the restarted association %s\n", mode,
> +			up ? "stays up" : "was shut down");
> +		return KSFT_FAIL;
> +	}
> +	return KSFT_PASS;

[Severity: Medium]
Can the close and shutdown modes pass here without a graceful shutdown?

In main() of sctp_restart.c, every recv() result other than -1 with EAGAIN
sets up to false, which is the passing result when want_up is false. That
covers:

	n == 0			graceful shutdown, the behaviour under test
	n < 0, other errno	for example ECONNRESET after a peer ABORT
	n > 0			data received on an association that is up

The kernel reports these cases separately. sctp_skb_recv_datagram() returns a
queued skb or the socket error first, and only gives end of file when
RCV_SHUTDOWN is set. A received ABORT sets the socket error to ECONNRESET.

If a later regression aborted the restarted association after connect()
completes, instead of going through sctp_sf_do_9_2_start_shutdown(), wouldn't
this still report "restart on a closed socket is shut down" as passing?

Could the outcomes be separated, so that n == 0 means shut down, n < 0 with
EAGAIN means still up, and anything else fails and prints n and errno?

[ ... ]

> diff --git a/tools/testing/selftests/net/sctp_restart.sh b/tools/testing/selftests/net/sctp_restart.sh
> --- /dev/null
> +++ b/tools/testing/selftests/net/sctp_restart.sh
> @@ -0,0 +1,71 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +#
> +# SCTP association restart by the peer in SHUTDOWN-RECEIVED state.
> +#
> +# TOPO: CLI_NS (veth0, 10.0.0.2) <---> (veth0, 10.0.0.1) SRV_NS
> +#
> +# The checks are done by sctp_restart, see there.
> +
> +source lib.sh
> +
> +ALL_TESTS="
> +	test_closed
> +	test_shutdown
> +	test_open
> +"
> +
> +setup()
> +{
> +	setup_ns CLI_NS SRV_NS || return
> +	defer cleanup_all_ns
> +
> +	ip -n "$SRV_NS" link add veth0 type veth peer name veth0 \
> +		netns "$CLI_NS" || return
> +	ip -n "$SRV_NS" addr add 10.0.0.1/24 dev veth0 || return
> +	ip -n "$CLI_NS" addr add 10.0.0.2/24 dev veth0 || return
> +	ip -n "$SRV_NS" link set veth0 up || return
> +	ip -n "$CLI_NS" link set veth0 up || return
> +}
> +
> +# $1: what the server does with its socket, $2: description
> +run_helper()
> +{
> +	RET=0
> +	setup
> +	check_err $? "setup failed"
> +	if [ "$RET" -eq 0 ]; then
> +		ip netns exec "$SRV_NS" \
> +			./sctp_restart "$SRV_NS" "$CLI_NS" "$1"
> +		check_err $?
> +	fi
> +	log_test "$2"
> +}
> +
> +test_closed()
> +{
> +	run_helper close "restart on a closed socket is shut down"
> +}
> +
> +test_shutdown()
> +{
> +	run_helper shutdown "restart after shutdown(SHUT_WR) is shut down"
> +}
> +
> +test_open()
> +{
> +	run_helper open "restart on an open socket stays up"
> +}
> +
> +require_command tc
> +modprobe -q sctp
> +if [ ! -d /proc/net/sctp ]; then
> +	echo "SKIP: SCTP not available"
> +	exit "$ksft_skip"
> +fi
> +
> +trap defer_scopes_cleanup EXIT
> +
> +tests_run
> +
> +exit "$EXIT_STATUS"

[Severity: Low]
Does this check_err() turn a skip from setup_ns() into a failure?

When ip netns add fails, for example without the needed privileges or
without CONFIG_NET_NS, setup_ns() in lib.sh returns $ksft_skip. setup()
passes this status on through "|| return", and run_helper() then gives
it to check_err().

check_err() does not look at the value. Unless FAIL_TO_XFAIL is set, any
non-zero status ends up in:

	ret_set_ksft_status $ksft_fail "$msg"

so the test reports FAIL where setup_ns() asked for a skip. The second
check_err $? in run_helper() has the same effect on the exit status of
./sctp_restart, so the helper has no way to report a skip either.

Could run_helper() handle $ksft_skip separately before it calls
check_err(), for example by passing it to ret_set_ksft_status(), for
both setup() and the helper?

[Severity: Low]
Shouldn't this test be skipped, rather than fail, when the kernel has no
netem qdisc?

The prerequisite checks in sctp_restart.sh cover tc and SCTP, but the
helper also depends on CONFIG_NET_SCH_NETEM. set_loss() in
sctp_restart.c runs:

	tc -n <ns> qdisc add dev veth0 root netem loss 100%

and calls exit(KSFT_FAIL) if the command fails. On a kernel with
CONFIG_IP_SCTP but without sch_netem, all three subtests are then
reported as failures, although nothing is wrong with the SCTP code.

The net selftests config does enable netem, so this only affects custom
configurations, but a missing prerequisite is expected to give a skip
with a reason, as is already done for SCTP here.

Could the script probe for netem before tests_run, and exit with
$ksft_skip if it is not available? Returning KSFT_SKIP from set_loss()
would not be enough by itself, because the check_err $? in run_helper()
turns any non-zero status into a failure.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227172253.4105668-1-w453y.me%40gmail.com
