Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326882;
	b=xOPRttZPdKaHwqipIVhk+Hayy8DyE2zFT0Z6tewXU6EN/9Cp5J/FpBMlfmUTTWnuKXWv
	 HM9PjifgRbOSGw844KsdqnCEkxKzx0NTGvJ94qcpgwnmcIVGMo2xvV4Y90bmJSyhG33L7
	 vO42vqOuA6OLEkVp0+j5Tg83PeezvCvTP5Jzn/W+jdrmHxJy8U6Le/VIfJ4qcv4rOHVSU
	 oQCApE3RG0aZVGiEQhryyATTeezAjahKQfuYt7vstyp5pXVgw0l1nM+v5DMkf5wAFL1ao
	 npJhtbOfws6Uh4YL/90oqSjC7meEpM4yf1ETC2COdhWx5xlijY1CMo8W3yVYOHp5FYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WF4c1KGP6FUnHueYr+zQxpL9K0hAsc60vj+wCac+5/w=;
	b=RzonCewunyH4hMOKXe+pTny7kTUyE0iGUa1NQO48515yGsnQhjMae+RYGvJ/wVEz2uvK
	 jwADgLKQv3Mvc3ytzShdx/2sLLElnozIVUC70QSR0yXornbJAok6SS9YuJSGonuU0MGWx
	 h8hY9LCCoR+yHAG7hYKCsuoxCMp2XCVUFAjm3WErZDnUjlXWIqEWSX9QgPziYmvFm3Zw8
	 +Tb1lX3a2qHcaL/rG7S1395qGHkuZtx6zNaKhDtpAryK+Wj+10Zom+JOGysuVbpJev2Bx
	 h5PaUfblmwUOXGqb9S5E6x/J1EOwYlCEDgPzdFFIGwFzUDHEX/RZHf136U6okig3nCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wSeK4Z1E;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9A0606A321
	for <linux-sctp@vger.kernel.org>; Sat, 26 Dec 2026 23:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D9A0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wSeK4Z1E
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386bd881d39so6379026eec.1
        for <linux-sctp@vger.kernel.org>; Sat, 26 Dec 2026 15:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326881; x=1798931681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WF4c1KGP6FUnHueYr+zQxpL9K0hAsc60vj+wCac+5/w=;
        b=wSeK4Z1EawwPfYqGn4tlSKXHN0awxNPqL+/bEqWDVW8TK9LZjlG4cKBC4GFB88D5jS
         KWbxeJJWixR/XC04qxXiT2lk3huo80i8K1WgpREjKd8P81NCZGNo2Lxx/iUiBmbWRKj9
         7wh2VdFTBy+wwSKU+GB71dKBKwmhsOMQ0VUOS9xUlq5sdJSc9yCkliXJ2LtiKw07Cb1A
         3KeztU0msfOHobFwG032sfeNTVlTM0wXjPiJIvwidnuHDgqEdVEhuHqWcBm+DPIMpq3H
         6eSFcTYSnYfXGd2L985zIeiFlkK0fs3lgSLg6D44vPnSqkGZEkFTkDdfkzsStViDiiLZ
         Yi9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326881; x=1798931681;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WF4c1KGP6FUnHueYr+zQxpL9K0hAsc60vj+wCac+5/w=;
        b=JjTqdv1CTlbURdlqVGwSRleKpfSS8++88auaYl5Xd2wmyy3t39B0CaLv9RjuM7umIV
         INc8CPJktkfB6gFtsIGmW2YWLRBLqhkyNwU8zYXJ0s5sOBpSS4bL7lszigcJ8RkmfnFP
         cooaR0SwmNspo0fMxz/2siTxKZ+LyQ3Ua/n9fKnImWuj2WsH352HOAIRIZgUrEKlHZV1
         qe00tYaqfJBxuA8mGrNbYPtXRABreVvn+3f4uHhCtXBdNYuNQ0MECdJVfKlcQ1B096gi
         95PGZFfzeptXu+o8MWoe+piON7G+QyxLkCAslad3//CmGSJZGFqUUFuzCt6anqUFmzI/
         9tnQ==
X-Gm-Message-State: AB4q+uEGi7H/kLcAqyfqCvw1/hugE/s+ItkcDOT8xvV95WkAHIC5vUDU
	Pdj/y6FiDI1CUImSJOoFIWZOTI/gPh1XzQCMEH5jcSr9Zi+VHVKTV+26
X-Gm-Gg: AZFdTZcO1raMGQ3uXBGUeUfZJUW4z8M29dgnRKG8ODQhmy6TtKly2jZSaQ5Crxxk6Iv
	vEBAWNdA08nAFwDNSOWqyIn7AvidT0SORqUZUuJ5hpc+DSgNqWBDR5fKRKhEV1a4qAMSk/pO8T/
	NnrNwSUTQe8rtzf7S9KNsfrtXOwsMBuZ7K7cUVIZn5YDCd4Ic1yMPfvd9vDgvv6P15LXeTlfMg/
	+UpdqOVOS0FpG2x0b+q/tjgLfl8O4dSdo9hXtdCDPLSTSGA3hdzeLrjFWcob+r5ZbdAGXnrKcpR
	yqIK/VKMqc2Yr+quI7ibIVqw38bRhw+1h7KdtE5mwCmkD2P8PknU1Tm9Cp+fttRh6fJBfZxT+2+
	2AV+Ja0lqn39BqlTyaqt+6b7Uw4GzUfR9yHhyp8mrzHkBLZUVUqqcy6UwHiZLP4EsK9SE3hH4nC
	Uv/Lt4GiyCbr0rkMwLIUKF9Er1rCI/b3v55jGdj1T036eD1l9s7qCNBJyfD8RnqWHyHp/g0rMgc
	63vo4ZHlAuyU9vr586bK3bkadZoi+WYmLwuYcEHzCJbLXmgDxlQLoGlcpDIMIEMc5ULi58cRD66
	hQqDqtwDks08/qaY+TQWXu519RQoyuWfy3q/F6tys4G9eJIuvIK95asw4trUm6A3xEZtykVOQx2
	NqDtRhY/01/rPgsbnrvtsPHvycUVx80Y4kOKWhW8PzbjgvoE4c71yUyUC8ED47vb2mbE56nCODW
	030A==
X-Received: by 2002:a05:7300:d0c:b0:381:1eb7:938e with SMTP id 5a478bee46e88-38b181e7711mr23967347eec.4.1798326881161;
        Sat, 26 Dec 2026 15:14:41 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm10252859eec.19.2026.12.26.15.14.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:14:40 -0800 (PST)
From: Austin Schuh <austin.linux@gmail.com>
To: Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Minghui Zhang <zhangminghui01@kylinos.cn>,
	Austin Schuh <austin.linux@gmail.com>
Subject: [PATCH net v3 00/10] sctp: fix abandoned messages, late fragments and partial delivery
Date: Sat, 26 Dec 2026 15:14:27 -0800
Message-ID: <20261226231437.304988-1-austin.linux@gmail.com>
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

This series fixes seven problems in the SCTP data path, found while working
on our userspace SCTP message bridge application, which uses PR-SCTP,
and adds selftests that reproduce each of them on an unmodified kernel.

Sender, PR-SCTP:

 1. A message abandoned after part of it was sent and acked, because its
    lifetime ran out or a message of higher priority pruned it, is never
    skipped: the unsent rest is freed without TSNs and no FORWARD TSN is
    sent, so the receiver waits for it forever and the stream, then the
    association, stalls.
 2. If the chunk a transport is timing for RTT is abandoned, RTT
    measurement stops for good on that transport, and the RTO stays where
    it was, backed off or not.

Receiver:

 3. A fragment of a skipped message can arrive after the FORWARD TSN.
    For an ordered message, the receiver then aborts the association.
    For an unordered I-DATA message, the fragment is merged into the
    next message.  With DATA, fragments that arrived before it are not
    freed either.
 4. With fragment interleave on, messages that waited in the lobby during
    partial delivery are overtaken by the ones the reassembly queue
    releases when it ends.
 5. With SCTP_PARTIAL_DELIVERY_POINT set, partial delivery starts with a
    gap below the message: an ordered message is handed over ahead of
    the one before it, or the stream stalls.
 6. If the peer restarts the association during partial delivery, the
    kernel acknowledges new data but never delivers it to the
    application.  With I-DATA it does deliver it, but doesn't tell the
    application that the earlier message was cut off.
 7. A FORWARD TSN about an earlier message, retransmitted ones included,
    aborts a live partial delivery, losing a reliable message and
    stalling its stream.

Patches 8-10 add the selftests.  8 and 9 add cases to sctp_ifwdtsn.sh for
1 and 2.  10 adds sctp_inject, a scripted peer that sends exact chunk
sequences over AF_PACKET, for 3-7: the orders that trigger them only
come up by chance with a real sender over a lossy link.  Each fix names
the cases that fail without it.

The fixes are independent, except that 7 needs 5 and 6: a partial
delivery that 7 no longer aborts could have started with a gap below
it, or have been left behind by a restart, and then not continue.  They
should be backported together.

Testing: on net/main (base below) in a virtme-ng VM with KASAN, lockdep
and kmemleak:
 - each commit built and run on its own against the final selftests:
   every case for a fix fails until that fix and passes from then on,
   apart from a few that check what net/main already gets right, and
   on the tip the sctp_ifwdtsn cases for 1 and 2 pass 10 runs out of 10
   and the sctp_inject ones 5 out of 5;
 - with any one part of a fix taken out (each of the four places 1
   skips the unsent rest from, its SEND_FAILED change and its PRIO
   accounting, each of the three RTT measurement clears in 2, the
   reassembly queue flush, the unordered skip expiry, keeping the
   newest unordered skip and forgetting the skips on a reset in 3, each
   of the three partial delivery checks and the lobby for whole
   messages in 7), only the cases for that part fail;
 - the RTT cases also pass with HZ=250;
 - sctp_ifwdtsn.sh, sctp_inject.sh and sctp_vrf.sh pass;
 - lksctp-tools func_tests pass, v4 and v6;
 - the bridge's own SCTP tests pass; two of them fail on net/main and
   pass from 1 on;
 - no KASAN or kmemleak reports, and one from lockdep that net/main
   gives too: sctp_bind_addr_state() walks an RCU list outside a reader
   section when an ABORT is processed from the socket backlog.
Patches 1 and 3 were also reproduced with the bridge itself between two
ARM64 boards, on a 6.12 vendor kernel, and fixed there by backports of
earlier versions of them.  Earlier versions of the patches, on 6.12 and
6.18, have also run in stress tests (large messages, PR-SCTP lifetimes,
loss, reordering and duplication from netem) and soaks on two ARM64
boards.
The series adds no warnings to net/sctp with W=1 under gcc, clang and
i386 allmodconfig, or with sparse.

The fixes, selftests and commit messages were written by an LLM coding
agent (Claude) working with me on the message bridge, and several were
also checked by a second review agent.  I also ran several rounds of
sashiko review locally, as on v1 and v2, and fixed what it found, except
for a few Low findings.  I reviewed every line before posting.  1 was
found by a unit test of the bridge, and 2 by running the bridge on an
ARM64 board.  3 was reported by Tim Budding while he was fixing
I-FORWARD-TSN; thanks, Tim:
https://lore.kernel.org/all/20261026052706.187296-1-tim.budding@gmail.com/
4, 5 and 7 were found by a stress test program the agent wrote to
exercise partial delivery, which the bridge doesn't reach as configured
today, and 6 by sashiko's review of v2.
Each commit message says how its bug was found.

Changes in v3, mostly from sashiko's review of v2:
 - 6 is new: end partial delivery when the association restarts.  7
   (6 in v2) removed the FORWARD TSN that used to end it; new
   restart_ends_pd and restart_ends_pd_idata cases.
 - 3: the skip kept for a stream is the highest one, not the last; say
   so in the comment and the commit message.
 - 10: fix the comment and description of fwdtsn_names_ordered_pd, whose
   FORWARD TSN reaches the first fragment handed over.  net/main has
   CONFIG_PACKET in the selftest config now, so don't add it.
 - add Minghui Zhang's Tested-by for v2 (thanks), except to 6, which is
   new, and 10, which has new cases.
 - rebased on net/main.
v2: https://lore.kernel.org/all/20261221001551.3139473-1-austin.linux@gmail.com/

Changes in v2 (v2 numbering), mostly from sashiko's review of v1 (thanks):
 - 1: give the unsent rest of the message one TSN instead of one per
   fragment, which could push the next message past the peer's TSN map,
   and drop the TSN map limit that is no longer needed.  Also do it
   when sent fragments are pruned for a message of higher priority or
   abandoned on retransmission, which could hang the same way, keeping
   the PRIO pruning accounting and the SCTP_SEND_FAILED events; new
   unsent_tail_prio, unsent_tail_t3 and unsent_tail_rtxq cases.
 - 3: with DATA, also free fragments of the skipped message that arrived
   before the FORWARD TSN, in one pass over the reassembly queue per
   FORWARD TSN; new early_ordered_data case.  Say that unordered DATA
   isn't covered.  New unordered_skip_highest and reset_skip cases for
   which skip is remembered.
 - 4: report the messages sctp_clear_pd() moves out of the lobby, so
   the reader is woken for them; put the stray comment back.
 - 6 (5 in v1, now after 5, which it needs): compare the FORWARD TSN
   with the first fragment of the message in partial delivery, not the
   last one handed over, which missed a FORWARD TSN that stopped in
   between.  While partial delivery goes on, send a whole reassembled
   message that the FORWARD TSN releases from the ordering lobby to the
   partial delivery lobby, instead of appending it to the message in
   partial delivery.  New fwdtsn_reaches_pd_start, fwdtsn_names_pd_only
   and pd_lobby_reaped cases.
 - 7, 8: the SEND_FAILED check compares with the number of fragments
   sent, and the unsent_tail_prio cases check the PRIO statistics; fix
   comments and headers.  7 also gets the new cases for 1 and 3.
 - 9: end the association with an ABORT, so a passing case doesn't
   leave it and its namespace for minutes; check that the receiver holds
   no data at the end, and that I-DATA partial delivery aborts name
   stream 1; make the late unordered fragments ones a sender could send,
   after another message; new unordered_skip_remembered case.
 - rebased on net/main.
v1: https://lore.kernel.org/all/20261213211121.1036527-1-austin.linux@gmail.com/

Austin Schuh (10):
  sctp: send a FORWARD TSN for the unsent rest of an abandoned message
  sctp: restart RTT measurement when the timed chunk is abandoned
  sctp: drop late fragments of skipped messages
  sctp: deliver the lobby first when partial delivery ends
  sctp: only start partial delivery when the message can finish
  sctp: end partial delivery when the association restarts
  sctp: only abort the partial delivery a FORWARD TSN skips
  selftests: net: sctp: test an expired message that was only partly
    sent
  selftests: net: sctp: test RTT measurement after the timed chunk is
    abandoned
  selftests: net: sctp: feed the receiver exact chunk sequences

 include/net/sctp/stream_interleave.h        |   1 +
 include/net/sctp/structs.h                  |   5 +
 include/net/sctp/ulpqueue.h                 |  10 +-
 net/sctp/associola.c                        |  15 +-
 net/sctp/chunk.c                            |   3 +-
 net/sctp/outqueue.c                         |  75 +-
 net/sctp/sm_statefuns.c                     |   6 +
 net/sctp/stream.c                           |  17 +-
 net/sctp/stream_interleave.c                |  80 +-
 net/sctp/ulpqueue.c                         | 149 +++-
 tools/testing/selftests/net/.gitignore      |   1 +
 tools/testing/selftests/net/Makefile        |   2 +
 tools/testing/selftests/net/sctp_ifwdtsn.c  | 595 +++++++++++++-
 tools/testing/selftests/net/sctp_ifwdtsn.sh | 161 +++-
 tools/testing/selftests/net/sctp_inject.c   | 859 ++++++++++++++++++++
 tools/testing/selftests/net/sctp_inject.sh  | 268 ++++++
 16 files changed, 2155 insertions(+), 92 deletions(-)
 create mode 100644 tools/testing/selftests/net/sctp_inject.c
 create mode 100755 tools/testing/selftests/net/sctp_inject.sh


base-commit: 76c16ec1e8dfdb7b0013d87ab97ec614e5f0e454
-- 
2.47.3

