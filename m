Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326884;
	b=WzJnqcmoIUVmSJRwTSckhiH8H2GqxQ2odDyNR34DYcea/R444PiaoT7Brc0bZl170qmY
	 um5LIjYEZA16c3qbkhp1bQ5zoQCrBWIrtoquyOqTsQtud599ck7y7ZVd8YxOhk0uIhOvA
	 r7TgHEj5tjgxvWqJsZwxeOYmDaWSv1unTZBCFJl9LdssPDM0/h7685eke6aY9Gnb+5x3B
	 6pAhbUJEQT0B/P4CuSbxLpplcouePbClJS5Z5bsUZIua4Pt5y0gj5hRjSlIsXEjd+9pA1
	 CyfCnd7xoQwHvnOJqK4v4kIdl/illCnTDV9Ti1lWRgFXLMwCHlzg02irADwOb5FTDKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XL/sYUZbcKmREJsKECbpWb0pc7m7reZYONdKs+qdKL0=;
	b=p8PsG/oAed1tXOonI1t6F8az27+3379rSQZHEK7hb0Hl9Mq4+ZA57hjYWQ9a8YkXZud/
	 D97H6ZlgLUe2dNdLa5VqBbnDxRN2v1fZ9ouHPk4dwjSch5D4oHezmZvgGTWncaDXUy1KH
	 rHfI6+mB1ZDCFtcY0Mc5pJuSYMj+OivuLGyNtLK9Rf0c5CrMd2JfWxONW+ZX6jnXuOsXS
	 EE8beVzgMsDVNlHnc1wR2UvarxZtl4siB7h/SgOVsRmgYKW1adhO9HN3LBsZZEt2raHu5
	 vsw35LubslgWksqmdgEsoxYn/vLXJ3c8tqx2ujURprk4z5Pi0f1NvXpmdj3R+tvksmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ApN6xA1I;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5350606A683
	for <linux-sctp@vger.kernel.org>; Sat, 26 Dec 2026 23:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5350606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ApN6xA1I
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab58f2d41so10074785eec.0
        for <linux-sctp@vger.kernel.org>; Sat, 26 Dec 2026 15:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326883; x=1798931683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XL/sYUZbcKmREJsKECbpWb0pc7m7reZYONdKs+qdKL0=;
        b=ApN6xA1I+CA0mJc3n6M6ck72gf6nDoioDOoILyXoSZJG+/CoSwZMIEvEhIoHgLwMJu
         wn+8SW59LAIizby/1Sg/IsObKuVOheu1A8UMuDNVizQJgZgr7iCFIdMeFkyID+M7J464
         a8kJCF+VQPJrxVMl0IlqHEWk/92+8N3EvuVNzlJIvz4o1SrOgmp7eNyQ8TABs5nPQy1l
         xhrwCyySGKbvAVEdgYDQBXTlRW9O5Z1TTNaKsj4IYYyee9ilHYiK33XpC2LK9jk05bq1
         6e+DtWOabuO9+5s/hB9CweQHz1h8Y1hirY+UxyUvb65GTxmGjjYw/wLip38shHLDdSiE
         t9jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326883; x=1798931683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XL/sYUZbcKmREJsKECbpWb0pc7m7reZYONdKs+qdKL0=;
        b=itoWKmqRe4P7iiBwFvt8pvPjLpXxuXemwYTtpFU7C3NxKhHzTB9J8uOfQH8+rWv+WO
         fYueCf8cxiNf1ON+ukVSM9nQV8WuPm3KDfgethPmc5wLxPT4620DwiOhl/o8AARY7NRi
         o+x+34kkfYrnjXb/PsA04/5ekXLVRLrgw+b6GWUYDkRUPpncn1MUI5PjDIiI9FyjE6oQ
         ktGibF0qoPZPwXkfEXQkreScHbo0WL5as3+gbKMTOSF/+urV+TlOtAPRrneeraXf6xl3
         bI+MPPWO1QDubi5J94aSfpAD8i3BAgtNEUeVgGyfPdrvX7Ksh0y5qTb0mSXGAGHwVDM4
         ZFsg==
X-Gm-Message-State: AB4q+uH8007FrJdcOEaVUOG5RUXykzWEeOenDHDfg3JkBGZc8dRWjyu1
	QrnKg4h9v+sCtT49L7gbdor5QHPXVxS1fWlVmDJAGdFxENbe7ffjnwL4
X-Gm-Gg: AZFdTZcKrMKh4lzAmge1dPI6apdQbKYI6R5CDnrH19DFUtF1bM5jIIKHoulzcIY+TWw
	1eayxNcfwlqe5e98B6voImWir9qR0uj/jGkedsp0rT1MjxyjdGVG9fq7JKv/Q+bkxeRQPH9UO1t
	v4U619ihOiGZuXi+GL8gPl4N72W8+kAqUdbN+9VFf4/Tn9yr6qYhWhXpdZC7T3lG+7oh68j1R9W
	gGlpr2zXvmZW792bY7CErT8LnaXqZc6BUsW280vg+yqJI+5Z6Qkpta90cCO+GrOPWHV5WXCED2u
	v092OX+tTtUHUu3B2nTjMDuCqZ9ExR0ca/RnijmnU9a9W5ywtJIKXKjzzLAGm/BEo1Z64jS2uuI
	jmIo8o68O5qO51DDL3l3gnfBBqYKKnuJ0vAr14jZnKuWCvkQ6tAhfpC31k8bCXfV+gZIf4xBDHN
	BlcttV2EKgmEvx0qtnHRxWhFyX16/SoUnZNmMlZD/d9TIfLpmENkfwkZMknKu3aNoP4skIdJjA6
	IEZ2L5P5vJ4fVXnnjYVnnJKxA0TZLSUAIiAqZguXAU1WJZzP384TWZLrPZFz8Pps7q9P0xRnzqC
	HOZmhhnO6079HKQsC8AEoJaI9T1gEAsYfbB/2T8O8+Iveqp6CjIudVgLjF9JosrGfe0LV0lxlSt
	9WuTswhKEr9fMiwmIsTphVPmFVrOrdy7tJqRaHEMoeOwDo+7vEKleMBEY1gEhpNEjSyUNKIeI/Z
	Mv7w==
X-Received: by 2002:a05:7300:fd13:b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-38b181e8086mr25109403eec.3.1798326882964;
        Sat, 26 Dec 2026 15:14:42 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm10252859eec.19.2026.12.26.15.14.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:14:42 -0800 (PST)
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
Subject: [PATCH net v3 02/10] sctp: restart RTT measurement when the timed chunk is abandoned
Date: Sat, 26 Dec 2026 15:14:29 -0800
Message-ID: <20261226231437.304988-3-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226231437.304988-1-austin.linux@gmail.com>
References: <20261226231437.304988-1-austin.linux@gmail.com>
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

A transport times one DATA chunk at a time for RTT: rto_pending says a
measurement is running and the chunk carries rtt_in_progress.  The
measurement ends when that chunk is acked, or is cleared when the chunk is
retransmitted.  If PR-SCTP abandons the chunk instead, neither happens:
it's never acked, so rto_pending stays set and no later chunk is timed.

RTT sampling from data then stops on that transport, so RTO stays where it
was, including after a T3-rtx doubled it.  Heartbeats are deferred while
data is flowing, so on a busy association nothing clears it.  RFC 9260
6.3.1 C4 requires a new measurement each round trip while data is in
flight.

Clear the measurement wherever a timed chunk can be abandoned, the same
way the retransmit path does.  Only a chunk's first transmission is
timed, while it is on its transport's transmitted list.  It can leave
that list abandoned in three places: when a SACK finds it expired
(sctp_check_transmitted()), when T3-rtx or fast retransmit does
(sctp_retransmit_mark()), and when it is pruned to make room in the
send buffer (sctp_prsctp_prune_sent()).  __sctp_outq_flush_rtx() also
abandons chunks, but only from the retransmit queue, and
sctp_retransmit_mark() has already cleared the measurement for those.

Found on an ARM64 board while testing an RTO.Min of 20 ms for our
userspace SCTP message bridge application, with 1% loss added by netem
and PR-SCTP messages sharing the association with a reliable stream.
One run's worst message latency was 674 ms, with the RTO backed off
from 20 ms to 640 ms by T3-rtx.  Traces showed RTT sampling stopping
early on the association in 11 of 18 runs, and in none of 28 with this
patch.

The rtt_abandon cases added to sctp_ifwdtsn.sh later in this series
reproduce this on an unmodified net/main.  After the timed chunk is
abandoned, the link's round trip goes from 100 ms to 300 ms.  Without
this patch, the smoothed RTT stays at 100 ms.  With it, it reaches about
225 ms, in 10 of 10 runs each.  There is a case for each of the three
places, and each fails with only its own call taken out.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Tested-by: Minghui Zhang <zhangminghui01@kylinos.cn>
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 net/sctp/outqueue.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/net/sctp/outqueue.c b/net/sctp/outqueue.c
index 2bb803a83c8f..187aa77c7d35 100644
--- a/net/sctp/outqueue.c
+++ b/net/sctp/outqueue.c
@@ -394,6 +394,16 @@ static int sctp_outq_abandon_unsent(struct sctp_outq *q,
 	return n;
 }
 
+/* An abandoned chunk never gets acked, so it can't finish an RTT measurement. */
+static void sctp_chunk_stop_rtt(struct sctp_chunk *chunk)
+{
+	if (chunk->rtt_in_progress) {
+		chunk->rtt_in_progress = 0;
+		if (chunk->transport)
+			chunk->transport->rto_pending = 0;
+	}
+}
+
 static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
 				  struct sctp_sndrcvinfo *sinfo,
 				  struct list_head *queue, int msg_len)
@@ -410,6 +420,7 @@ static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
 			continue;
 
 		chk->msg->abandoned = 1;
+		sctp_chunk_stop_rtt(chk);
 		list_del_init(&chk->transmitted_list);
 		sctp_insert_list(&asoc->outqueue.abandoned,
 				 &chk->transmitted_list);
@@ -521,6 +532,7 @@ void sctp_retransmit_mark(struct sctp_outq *q,
 
 		/* If the chunk is abandoned, move it to abandoned list. */
 		if (sctp_chunk_abandoned(chunk)) {
+			sctp_chunk_stop_rtt(chunk);
 			list_del_init(lchunk);
 			sctp_insert_list(&q->abandoned, lchunk);
 			sctp_outq_abandon_unsent(q, chunk->msg, NULL);
@@ -1523,6 +1535,7 @@ static void sctp_check_transmitted(struct sctp_outq *q,
 				    transmitted_list);
 
 		if (sctp_chunk_abandoned(tchunk)) {
+			sctp_chunk_stop_rtt(tchunk);
 			/* Move the chunk to abandoned list. */
 			sctp_insert_list(&q->abandoned, lchunk);
 			sctp_outq_abandon_unsent(q, tchunk->msg, NULL);
-- 
2.47.3

