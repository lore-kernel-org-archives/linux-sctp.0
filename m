Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798392193;
	b=UvSf9avlCZ8ZMaX4zKSPGeGb8l3Wnq3eGHFb0HIsNjCs6pehucKFbJA1xcn0GMFfy/UH
	 N97irgEh+2ezCbiUhh+dLVdEJqOM/9GQZ8DAjhgRhxO3v1GMihlyipVPPwUtKcFPXebus
	 pYOVy7Nsdd95TQCqYk3W5oI47IvvOzKxhOChODyR4VKlkAI9VLa/DRRFg659HLGnHe4t0
	 4Lt8u8BlIc1pTU2kZFeb1cVoO8tR14iVuoMtpXi7l2XbAveWdl7CjQuV+4YL7kr0P7C5n
	 AuM0ZSyxMjpXdbf3d1PfTIK8YN0gqzYStoQg7FdSQBvAHH7JPvY1Pv2bkXBZJF6yaxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798392193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ij6zcLDXBAMNd96azjUMq4wHtUqhJTfRJbsgOhq5kXY=;
	b=2WnPLj97B4UzLoYUNcvUBlHagg3D28Ji1Ijn4XZoEKd34C3TCFpEmOV147+SWxvGbrNZ
	 gLDobgC1WHKwJFy14kzAkdMhMve1byoriqZ1W4UmIh4JEM8UpEMUJyrwK9lwNtbjUNh0m
	 4ZW0Mdz5amFCT6s5wXjFdOVjxP41kmJ400xMxgywmyi/Yk3B9v6YES5O6WuzH1rmIQ02u
	 yZD5tFAZMaZ9vqfuP2d1QNmKTH5eObMX91vwUcUTaTCUk5YLQG6exRU+xf6bEVsehJTYM
	 AUlFSz1899f0U/ol0v8zar7blOSM2cQLRdjGF9NBxyZJP/LRKIvWhbWVL4tl2uJR5GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h8+yYc6Q;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE96606A31A
	for <linux-sctp@vger.kernel.org>; Sun, 27 Dec 2026 17:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFE96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h8+yYc6Q
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso2897068a91.2
        for <linux-sctp@vger.kernel.org>; Sun, 27 Dec 2026 09:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798392191; x=1798996991; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ij6zcLDXBAMNd96azjUMq4wHtUqhJTfRJbsgOhq5kXY=;
        b=h8+yYc6QxgDw5nd5muDPQ9PjiCytABNpAEUoMZzw9wEMGCD933njl6pyOC75h1ojEo
         YcLaFHYY+AUwiJ9uACI4rJBn9POSmZvHLrKf6JNKNBDvnQ60ntON+yKBfETYWMlBKr0z
         sF+ZaghD1y7ZVVfR7DsvD38GYqAuXIA9EpTd5iRgDXFtnExp9eyJ3M7Y0LHQhpzwKRGy
         wUheab+Ox2Ts2kdHnRhiiK1spgC4BkGB6ASMtEr3YRQCgT5DVTv6Jy4D/sa+OSricZrR
         u82Ujpw3FAQk2yLivnCXFXnm65EFvGMWZNv464kXcRJQHqt+/CcuFVEHceC3riXCEYsg
         gLDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798392191; x=1798996991;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ij6zcLDXBAMNd96azjUMq4wHtUqhJTfRJbsgOhq5kXY=;
        b=n68jPcezeGs/yEjXDPz3ZV++aqFF5BuvRxhJd4MsyNTO0ah59Ep6dD2BkUmVhmM9V+
         EZamZSqMrwncm92uQmTnD8rTwQvP0KvbPWaKij/pGTgT8rHWlUtR2P5Zu4CgHPdcf07i
         XllY3QGrzkA4iEav5y25NElpJ/QoMhOqB4yGELV4S1BulAVgtX6Nu5H9vfxz8h/YpSV5
         J4Yt2tezfvqPthq3klRA8xcmkIyZumcupwBUDtEa1VUYroVz99qnVoujxiufylPnatEs
         amt9D1xtAwPBzSMarcDw2GRXzOXTTbH93g+LX0MDOfnROx1FAHYYCMjYusRzZBo5/j3Z
         xKrw==
X-Forwarded-Encrypted: i=1; AL+hErGvsk+iDAWYJdL/4UPXJLjkDSwC0+d6qtfIeuiY858ZtX+A3I8G5/sYFBAWX6CNQN8TXhf2BMvfoduI@vger.kernel.org
X-Gm-Message-State: AB4q+uF7cVJU6pSOXivKZxLIKZ5l22fz4joRRkjo6+2nLnwnTFpTIYBW
	8Kc2eMKLzxrcliduiTquAXeC4FhMZ7V+VB8WmQJGoioDS3znY3B07ZVs
X-Gm-Gg: AZFdTZeYhh1/rtG8bjBXHePJTA5uJg8eFeSfNBGmGiXfTEJcIxQYUqRt01KiGxFemII
	/BCDVb0JDPNckbCxz4+uAy2Cv6GXL5LSsrsMRHj8yYkm6nE/xtHBc1806s0uhgfJUd9+95Z76O7
	71Y49lB6bDD0b3kDNWpQP01stFirhzg6Rq4KC4qiNZRtbXxZ97hViBe4jSmoxc8+vrpqn+O2od4
	JjZ++0fQMuAF6OU7gvbfCp+MUv3hMUahgmoywzoZBovhmNg2Ie1SqfjJj1eNVEDvTyI/BwgT41r
	3YFPSYk3hrqjKxJ/BpMJiiGPTCvqoBp8Al1wnu3lExOfQ7hRpHBRzHWMyhvkgk5jaDOGWTYHHWJ
	KNj94kSDXrZW6ihYPVY6S8xoYVExzr/49CiXdHMLaew5gNFDMLz7EC8qJ9VTgQWeb0EIqr2hrfQ
	04vi99PN/R6FoEa0YGp0wbaLsyPHicL46sMVPxmbmwh8PBHjrThH+gOrs0Fss/kbiC+g6DEF9TE
	l/YBejpbMtL96PGRCcBsIxPWDxZ1NWjM1jEx7wB+By3BmQqSeMvFTzrF/SIyo1cBgl/Bel1Amsc
	DgAhbklqsXIWef3ECUyhK5XP0IhymgFS2wMurlhOPka5oXMuIZ3T
X-Received: by 2002:a17:90b:3c49:b0:3bb:f5c6:24e1 with SMTP id 98e67ed59e1d1-3bbf5c6251fmr10386096a91.8.1798392191204;
        Sun, 27 Dec 2026 09:23:11 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb971ad0c3sm16252027a91.1.2026.12.27.09.23.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:23:10 -0800 (PST)
From: Abdul Wasey <w453y.me@gmail.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	linux-sctp@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>
Subject: [PATCH net 2/2] selftests: net: sctp: test a peer restart in SHUTDOWN-RECEIVED state
Date: Sun, 27 Dec 2026 17:22:53 +0000
Message-ID: <20261227172253.4105668-3-w453y.me@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227172253.4105668-1-w453y.me@gmail.com>
References: <20261227172253.4105668-1-w453y.me@gmail.com>
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Restart the client while the association of the server is in
SHUTDOWN-RECEIVED state. If the server closed its socket, or shut it
down for sending, the association has to be shut down. If the socket is
still open, it has to stay up.

netem drops the data sent by the server, to stay in this state, and the
ABORT sent by the client, to hide the restart from the server.

Signed-off-by: Abdul Wasey <w453y.me@gmail.com>
---
 tools/testing/selftests/net/.gitignore      |   1 +
 tools/testing/selftests/net/Makefile        |   2 +
 tools/testing/selftests/net/sctp_restart.c  | 177 ++++++++++++++++++++
 tools/testing/selftests/net/sctp_restart.sh |  71 ++++++++
 4 files changed, 251 insertions(+)
 create mode 100644 tools/testing/selftests/net/sctp_restart.c
 create mode 100755 tools/testing/selftests/net/sctp_restart.sh

diff --git a/tools/testing/selftests/net/.gitignore b/tools/testing/selftests/net/.gitignore
index dfba4e133..095f3ea30 100644
--- a/tools/testing/selftests/net/.gitignore
+++ b/tools/testing/selftests/net/.gitignore
@@ -36,6 +36,7 @@ reuseport_dualstack
 rxtimestamp
 sctp_hello
 sctp_ifwdtsn
+sctp_restart
 sk_bind_sendto_listen
 sk_connect_zero_addr
 sk_so_peek_off
diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 5c9bec88f..a1e10b01a 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -94,6 +94,7 @@ TEST_PROGS := \
 	run_netsocktests \
 	rxtimestamp.sh \
 	sctp_ifwdtsn.sh \
+	sctp_restart.sh \
 	sctp_vrf.sh \
 	skf_net_off.sh \
 	srv6_csum_complete_test.sh \
@@ -170,6 +171,7 @@ TEST_GEN_FILES := \
 	rxtimestamp \
 	sctp_hello \
 	sctp_ifwdtsn \
+	sctp_restart \
 	skf_net_off \
 	so_netns_cookie \
 	so_rcv_listener \
diff --git a/tools/testing/selftests/net/sctp_restart.c b/tools/testing/selftests/net/sctp_restart.c
new file mode 100644
index 000000000..6b47227d5
--- /dev/null
+++ b/tools/testing/selftests/net/sctp_restart.c
@@ -0,0 +1,177 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Helper for sctp_restart.sh: restart the client while the association of the
+ * server is in SHUTDOWN-RECEIVED state, and check if it stays up.
+ *
+ * Runs in the server's netns, the client's sockets are created in the other.
+ */
+#include <errno.h>
+#include <fcntl.h>
+#include <sched.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <arpa/inet.h>
+#include <netinet/in.h>
+#include <sys/socket.h>
+#include <sys/time.h>
+#include <linux/sctp.h>
+
+#include "kselftest.h"
+
+#ifndef SOL_SCTP
+#define SOL_SCTP	132
+#endif
+
+#define SRV_ADDR	"10.0.0.1"
+#define CLI_ADDR	"10.0.0.2"
+#define SRV_PORT	5000
+#define CLI_PORT	5001
+
+static void die(const char *what)
+{
+	fprintf(stderr, "%s: %s\n", what, strerror(errno));
+	exit(KSFT_FAIL);
+}
+
+static void set_loss(const char *ns, bool on)
+{
+	char cmd[256];
+
+	if (on)
+		snprintf(cmd, sizeof(cmd),
+			 "tc -n %s qdisc add dev veth0 root netem loss 100%%",
+			 ns);
+	else
+		snprintf(cmd, sizeof(cmd), "tc -n %s qdisc del dev veth0 root",
+			 ns);
+	if (system(cmd)) {
+		fprintf(stderr, "failed: %s\n", cmd);
+		exit(KSFT_FAIL);
+	}
+}
+
+static int sctp_socket(const char *addr, int port)
+{
+	struct sockaddr_in sa = {
+		.sin_family = AF_INET,
+		.sin_port = htons(port),
+	};
+	/* Don't retransmit the lost data during the test. */
+	struct sctp_rtoinfo rto = {
+		.srto_assoc_id = SCTP_FUTURE_ASSOC,
+		.srto_initial = 30000,
+		.srto_min = 30000,
+		.srto_max = 60000,
+	};
+	struct timeval tv = { .tv_sec = 2 };
+	int fd, one = 1;
+
+	fd = socket(AF_INET, SOCK_STREAM, IPPROTO_SCTP);
+	if (fd < 0)
+		die("socket");
+	if (setsockopt(fd, SOL_SCTP, SCTP_RTOINFO, &rto, sizeof(rto)))
+		die("SCTP_RTOINFO");
+	if (setsockopt(fd, SOL_SOCKET, SO_REUSEADDR, &one, sizeof(one)))
+		die("SO_REUSEADDR");
+	if (setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &tv, sizeof(tv)))
+		die("SO_RCVTIMEO");
+	inet_pton(AF_INET, addr, &sa.sin_addr);
+	if (bind(fd, (struct sockaddr *)&sa, sizeof(sa)))
+		die("bind");
+	return fd;
+}
+
+static void do_connect(int fd)
+{
+	struct sockaddr_in sa = {
+		.sin_family = AF_INET,
+		.sin_port = htons(SRV_PORT),
+	};
+
+	inet_pton(AF_INET, SRV_ADDR, &sa.sin_addr);
+	if (connect(fd, (struct sockaddr *)&sa, sizeof(sa)))
+		die("connect");
+}
+
+int main(int argc, char **argv)
+{
+	struct linger abort_on_close = { .l_onoff = 1 };
+	int lfd, sfd, cfd, srv_ns, cli_ns;
+	const char *srv, *cli, *mode;
+	bool up, want_up;
+	char path[256];
+	char buf[100];
+	ssize_t n;
+
+	if (argc != 4) {
+		fprintf(stderr, "usage: %s <server netns> <client netns> <close|shutdown|open>\n",
+			argv[0]);
+		return KSFT_FAIL;
+	}
+	srv = argv[1];
+	cli = argv[2];
+	mode = argv[3];
+	want_up = !strcmp(mode, "open");
+
+	srv_ns = open("/proc/self/ns/net", O_RDONLY);
+	snprintf(path, sizeof(path), "/run/netns/%s", cli);
+	cli_ns = open(path, O_RDONLY);
+	if (srv_ns < 0 || cli_ns < 0)
+		die("open netns");
+
+	lfd = sctp_socket(SRV_ADDR, SRV_PORT);
+	if (listen(lfd, 1))
+		die("listen");
+
+	if (setns(cli_ns, CLONE_NEWNET))
+		die("setns");
+	cfd = sctp_socket(CLI_ADDR, CLI_PORT);
+	do_connect(cfd);
+	sfd = accept(lfd, NULL, NULL);
+	if (sfd < 0)
+		die("accept");
+
+	/* The data is lost: the server stays in SHUTDOWN-RECEIVED. */
+	set_loss(srv, true);
+	memset(buf, 0, sizeof(buf));
+	if (send(sfd, buf, sizeof(buf), 0) != sizeof(buf))
+		die("send");
+	if (shutdown(cfd, SHUT_WR))
+		die("client shutdown");
+	n = recv(sfd, buf, sizeof(buf), 0);
+	if (n) {
+		fprintf(stderr, "server: no end of file after the client's SHUTDOWN\n");
+		return KSFT_FAIL;
+	}
+
+	if (!strcmp(mode, "close")) {
+		if (close(sfd))
+			die("server close");
+	} else if (!strcmp(mode, "shutdown")) {
+		if (shutdown(sfd, SHUT_WR))
+			die("server shutdown");
+	}
+
+	/* The ABORT is lost: the server doesn't see the client going away. */
+	set_loss(cli, true);
+	if (setsockopt(cfd, SOL_SOCKET, SO_LINGER, &abort_on_close,
+		       sizeof(abort_on_close)))
+		die("SO_LINGER");
+	close(cfd);
+	set_loss(cli, false);
+	set_loss(srv, false);
+
+	cfd = sctp_socket(CLI_ADDR, CLI_PORT);
+	do_connect(cfd);
+	n = recv(cfd, buf, sizeof(buf), 0);
+	up = n < 0 && errno == EAGAIN;
+	if (up != want_up) {
+		fprintf(stderr, "%s: the restarted association %s\n", mode,
+			up ? "stays up" : "was shut down");
+		return KSFT_FAIL;
+	}
+	return KSFT_PASS;
+}
diff --git a/tools/testing/selftests/net/sctp_restart.sh b/tools/testing/selftests/net/sctp_restart.sh
new file mode 100755
index 000000000..1686ab673
--- /dev/null
+++ b/tools/testing/selftests/net/sctp_restart.sh
@@ -0,0 +1,71 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# SCTP association restart by the peer in SHUTDOWN-RECEIVED state.
+#
+# TOPO: CLI_NS (veth0, 10.0.0.2) <---> (veth0, 10.0.0.1) SRV_NS
+#
+# The checks are done by sctp_restart, see there.
+
+source lib.sh
+
+ALL_TESTS="
+	test_closed
+	test_shutdown
+	test_open
+"
+
+setup()
+{
+	setup_ns CLI_NS SRV_NS || return
+	defer cleanup_all_ns
+
+	ip -n "$SRV_NS" link add veth0 type veth peer name veth0 \
+		netns "$CLI_NS" || return
+	ip -n "$SRV_NS" addr add 10.0.0.1/24 dev veth0 || return
+	ip -n "$CLI_NS" addr add 10.0.0.2/24 dev veth0 || return
+	ip -n "$SRV_NS" link set veth0 up || return
+	ip -n "$CLI_NS" link set veth0 up || return
+}
+
+# $1: what the server does with its socket, $2: description
+run_helper()
+{
+	RET=0
+	setup
+	check_err $? "setup failed"
+	if [ "$RET" -eq 0 ]; then
+		ip netns exec "$SRV_NS" \
+			./sctp_restart "$SRV_NS" "$CLI_NS" "$1"
+		check_err $?
+	fi
+	log_test "$2"
+}
+
+test_closed()
+{
+	run_helper close "restart on a closed socket is shut down"
+}
+
+test_shutdown()
+{
+	run_helper shutdown "restart after shutdown(SHUT_WR) is shut down"
+}
+
+test_open()
+{
+	run_helper open "restart on an open socket stays up"
+}
+
+require_command tc
+modprobe -q sctp
+if [ ! -d /proc/net/sctp ]; then
+	echo "SKIP: SCTP not available"
+	exit "$ksft_skip"
+fi
+
+trap defer_scopes_cleanup EXIT
+
+tests_run
+
+exit "$EXIT_STATUS"
-- 
2.53.0

