Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196291;
	b=jfeHiX9GKSH1Zt2YxW1W8bBGgrqv4tKS1d2HTjBEM205lVdjjyCu9LGDfUjMJXBx/AjK
	 SzOnGcmhKpyilkgsWLICiJt3XUedje1DNkvgAoc4kHMCB9g3Ua7VhydRoHEBw7/ZmvPNv
	 j0YaBwILmJgmHV9xiGZclXbY2hv13yoTVrT/tYAKc2VveyzqvG0Nc5nJs54uz1050ArFS
	 /40/ZvQCk4YoJyfm1c/X7zRk5KEodFYHks1ypTBCfgr12EPTY7IC1gLz6dggR6mt8CIoW
	 7FtxV/BR3BVrEIyyH8BIPU0XDciLAvUhKnD/1bBFN1NcXFp0c1ppgW4kGd+i+r3YfBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ahwcX6RNeOzVq/MEWufYt1lEy7xtdKR0nx540sHXGqE=;
	b=1W7pXG98UQlf2CuYNUoGQwgZBbY2byzjiy7IGTU6Lx/It2DZ2uI+T61CF+2AgTTgoAEq
	 v/MLr8d8AKBxlH6gSvsZjGOdzwOvAPVPQ0m3QgZ5XLvu1djBlzu/AITSGW7TnlXB4xvcg
	 07gSSvroDNvQBFlKFs+3BKjp2FUZkseLymRipLxJSYX5Cchlqsy65a4/NL3qfB0dw3zn5
	 L54Q8yxS6KGNnk5ABA6t54CxDfbxe/hlB6gaSUdZ1neSqgcIqaWmdUumsceV/jMkyHVUG
	 SCWFHbanC0WSozb09C0QlEW/IBMzQJGZZonifqyx8d8sFG5ZVhzxKLTIoHYCslgbHxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUAMTQQY;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 207CD606A32E
	for <linux-sctp@vger.kernel.org>; Sun, 13 Dec 2026 21:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 207CD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUAMTQQY
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a3c08d6928so3519563c88.0
        for <linux-sctp@vger.kernel.org>; Sun, 13 Dec 2026 13:11:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196290; x=1797801090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ahwcX6RNeOzVq/MEWufYt1lEy7xtdKR0nx540sHXGqE=;
        b=HUAMTQQYhjJkboWR7CxVdYIsNVpv35BhKL4K80crYH6AWrW0MLO8s6zdkImKrYolhI
         VxRlqnIq0ZrhDS3D8KbEbX7DDd/wzrdTQSlCkjX1cuB8bBhHdhUz2pzUKzyofC+EP27P
         +iyb7Y+23ZWIkU/+pQIubXH/cp9clDEjEgduBvvhuwlHr6lfkOuzBT+sZX1XBaDrDVrN
         5+/mTnF8ss3oKkN+yDmtcpwDG5uoROIucqrTlB0gYYeT9mEXlzU4v+RNfwRKTIBeXlqn
         LxROB/MX3+pfoHT27YxvQ1L8Cf//4a5d+r3jMtAr1ksw4e/rrAfNwZ3JGJISqasOmkNI
         DY2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196290; x=1797801090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ahwcX6RNeOzVq/MEWufYt1lEy7xtdKR0nx540sHXGqE=;
        b=FREO5r1KcbjBfXIZGyLZNnUssOWHq6wownVJFIL5/bqSO6T1s1WVI3ghk+GeTApano
         wsMzGX0a1GKW3aXUasQ+3Dzbd9PPI0hhmu/NxOCYEIvY0ZlvQzmClapBfVDlcSOapMYu
         IunqUUJn7/cDg8yFytMvLUK8y5zKY+H7ieXk8KTXo1E06KbLAW8TSHH1JcfFR66ZH7lK
         4Byw4sUaaF0j/sq9GNDpxT2ZuboXEIhiOtVZmzw2MHSxZxFtM77ecgdY5RYDiMjuR7xh
         wgSLzXtOYMTE2dhFMwotsmkEHIEwBywv9vp0RQIAuPfcPktolf7utw/TdCUsK4JAQRu8
         dZBA==
X-Forwarded-Encrypted: i=1; AL+hErGJ0MuYG2Ar4vdx4QvyYqWuyK6JRA3tpCKOSs2DiJmrG/pxTn9DM1bLVPYIvjIt8EyMf14eFoAMtyJX@vger.kernel.org
X-Gm-Message-State: AB4q+uGVNyZBnmsGZoon8IsZDwaBz64LhyK8oSUaN4Yyo2sIgWBWqrlI
	EDhKhp7KGOfvbynCgdG3EaElQGGMsgUkO3CSA+Y6IO3kxLsQdGBplLcz
X-Gm-Gg: AZFdTZc5uzaIjjUDEz9rE4fT7Fp65QefkggtobqWs7UmZx1Rp0nKKJG5b1tXWT1bbfA
	GQL/87RRpo/ZkmsDr+HecCvJEQiI/a8QR3PtVqr7esSrOZx5Q4zNF2GpHBclRAJLIXKCc7EESyy
	6RHj79jvty0Q+QlJd9ngIM0jlRyBCF0PpzzPIJrcFGh4NsLQCu8YxeS0pLWPOz19twAW0/NDciJ
	l2UbZItoQzSs1bTIn9hKKGheLrevmBKA3pVYzmHk6Z3bj4c94kKxU/Ezb2hxYMqQKQF+CL8Hu/r
	Zv/YosZLjTQfvt8EgK/5w43UYPVbgR2/dxEe2nbQ1TLVa2qPik9hgwjkNFfnwi5I62rXjJF46wq
	SBbW6YhrWr1xpqAKQUvrV3suxH/SWFpqBP2KqShcboRm4+I5P/JkuAJDOwGSPnfrS1rO4xw2CYB
	W68nGfawAHdbgqturBPW1fPzQbtTJfIZvasXC0c9+O6WN40X4M1MS7pUfp0htgPlbhsZisifgdI
	peoki5+ml2saFRqWqjstmu1SKy2z1oVmxw+89ghUXACuhxOaxjQujzvToTVz5xWXQgt2DI9dFV/
	r3HvFJDqxBY22RH37wNgjreCqQd3kixJ2dkAq9e97wYEKnq7dlQPfgGGju2dBHtXAl9OPc33XVb
	ndpS5bnCOfCfNHVmaiVQk8rVic8Br/Vl+7zKyRI5lJfPKQ+yYqNoXv/zw
X-Received: by 2002:a05:7300:fd08:b0:387:cb1:2214 with SMTP id 5a478bee46e88-389f63d5f1bmr6606426eec.22.1797196290048;
        Sun, 13 Dec 2026 13:11:30 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm23146750eec.3.2026.12.13.13.11.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:11:28 -0800 (PST)
From: Austin Schuh <austin.linux@gmail.com>
To: Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Austin Schuh <austin.linux@gmail.com>
Subject: [PATCH net 0/9] sctp: fix abandoned messages, late fragments and partial delivery
Date: Sun, 13 Dec 2026 13:11:12 -0800
Message-ID: <20261213211121.1036527-1-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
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

This series fixes six problems in the SCTP data path, found while working
on our userspace SCTP message bridge application, which uses PR-SCTP,
and adds selftests that reproduce each of them on an unmodified kernel.

Sender, PR-SCTP:

 1. A message whose lifetime runs out after part of it was sent and
    acked is never skipped: the unsent rest is freed without TSNs and no
    FORWARD TSN is sent, so the receiver waits for it forever and the
    stream, then the association, stalls.
 2. If the chunk a transport is timing for RTT is abandoned, RTT
    measurement stops for good on that transport, and the RTO stays where
    it was, backed off or not.

Receiver:

 3. A fragment of a skipped message can arrive after the FORWARD TSN.
    For an ordered message, the receiver then aborts the association.
    For an unordered I-DATA message, the fragment is merged into the
    next message.
 4. With fragment interleave on, messages that waited in the lobby during
    partial delivery are overtaken by the ones the reassembly queue
    releases when it ends.
 5. A FORWARD TSN about an earlier message, retransmitted ones included,
    aborts a live partial delivery, losing a reliable message and
    stalling its stream.
 6. With SCTP_PARTIAL_DELIVERY_POINT set, partial delivery starts with a
    gap below the message: an ordered message is handed over ahead of
    the one before it, or the stream stalls.

Patches 7-9 add the selftests.  7 and 8 add cases to sctp_ifwdtsn.sh for
1 and 2.  9 adds sctp_inject, a scripted peer that sends exact chunk
sequences over AF_PACKET, for 3-6: the orders that trigger them only
come up by chance with a real sender over a lossy link.  Each fix names
the cases that fail without it.

The fixes are independent, except that 5 and 6 touch the same partial
delivery code and are ordered to apply in sequence; they should be
backported together.

Testing: on net/main (base below) in a virtme-ng VM with KASAN, lockdep
and kmemleak:
 - each commit built and run on its own against the final selftests:
   every new case fails until its fix and passes from then on, and on
   the tip the new sctp_ifwdtsn cases pass 10 runs out of 10 and the
   sctp_inject ones 5 out of 5;
 - with any one part of a fix taken out (the TSN map limit and the
   SEND_FAILED change in 1, each of the three RTT measurement clears in
   2, the unordered skip expiry in 3, each of the three partial delivery
   checks in 5), only the cases for that part fail;
 - the RTT cases also pass with HZ=250;
 - the unsent_tail cases also pass with each stream scheduler;
 - sctp_ifwdtsn.sh, sctp_inject.sh and sctp_vrf.sh pass;
 - lksctp-tools func_tests pass, v4 and v6;
 - no KASAN, lockdep or kmemleak reports.
Patches 1 and 3 were also reproduced with the bridge itself between two
ARM64 boards, on a 6.12 vendor kernel, and fixed there by backports of
the same patches.  Earlier versions of the patches, on 6.12 and 6.18,
have also run in stress tests (large messages, PR-SCTP lifetimes, loss,
reordering and duplication from netem) and soaks on two ARM64 boards.
The series adds no warnings to net/sctp with W=1 under gcc, clang and
i386 allmodconfig, or with sparse (its two warnings in sm_make_chunk.c
are already there).

The fixes, selftests and commit messages were written by an LLM coding
agent (Claude) working with me on the message bridge, and several were
also checked by a second review agent.  I also ran four rounds of
sashiko review on the series locally and fixed what it found, except for
a few Low findings; the last round found nothing above Low.  I reviewed
every line before posting.  1 was found by a unit test of the bridge,
and 2 by running the bridge on an ARM64 board.  3 was reported by Tim
Budding while he was fixing I-FORWARD-TSN; thanks, Tim:
https://lore.kernel.org/all/20261026052706.187296-1-tim.budding@gmail.com/
4-6 were found by a stress test program the agent wrote to exercise
partial delivery, which the bridge doesn't reach as configured today.
Each commit message says how its bug was found.

Austin Schuh (9):
  sctp: send a FORWARD TSN for the unsent rest of an abandoned message
  sctp: restart RTT measurement when the timed chunk is abandoned
  sctp: drop late fragments of skipped messages
  sctp: deliver the lobby first when partial delivery ends
  sctp: only abort the partial delivery a FORWARD TSN skips
  sctp: only start partial delivery when the message can finish
  selftests: net: sctp: test an expired message that was only partly
    sent
  selftests: net: sctp: test RTT measurement after the timed chunk is
    abandoned
  selftests: net: sctp: feed the receiver exact chunk sequences

 include/net/sctp/stream_interleave.h        |   1 +
 include/net/sctp/structs.h                  |   5 +
 include/net/sctp/ulpqueue.h                 |   7 +
 net/sctp/chunk.c                            |   3 +-
 net/sctp/outqueue.c                         |  50 ++
 net/sctp/sm_statefuns.c                     |   6 +
 net/sctp/stream.c                           |  17 +-
 net/sctp/stream_interleave.c                |  75 +-
 net/sctp/ulpqueue.c                         | 111 ++-
 tools/testing/selftests/net/.gitignore      |   1 +
 tools/testing/selftests/net/Makefile        |   2 +
 tools/testing/selftests/net/config          |   1 +
 tools/testing/selftests/net/sctp_ifwdtsn.c  | 357 ++++++++--
 tools/testing/selftests/net/sctp_ifwdtsn.sh |  72 +-
 tools/testing/selftests/net/sctp_inject.c   | 734 ++++++++++++++++++++
 tools/testing/selftests/net/sctp_inject.sh  | 210 ++++++
 16 files changed, 1577 insertions(+), 75 deletions(-)
 create mode 100644 tools/testing/selftests/net/sctp_inject.c
 create mode 100755 tools/testing/selftests/net/sctp_inject.sh


base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
-- 
2.47.3

