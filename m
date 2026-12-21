Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812158;
	b=NCDsdwUonaH35zqbOntzi6PdivINk6haJlYK8C8mzzf6zh3lSV5xm2EZdneoQVaEiTU0
	 aEoeBWZjdvV8eQirLRgp+xW7AiN/z4PFdGDY2x7Rnzumkhy85Ir4NSAJxhYq7WGt0jpV7
	 40Xv0Vde8Rz5Imc+DfKjcKwpeGeStCi0N+OJPLREjH8RZ+nWXTUeqcrEraWwk6F96OCJq
	 wi6ShM/rq3P/TlBO+uPXkqQ7SXRmgjoO6Ry/4MTlbKXWGhUCgwpo1621cn5lpeVbF6T0g
	 J3J3dHcUNVBG3iauU7tL9hYJtwd+toWxclxyvX91GbHSG2SuOsH+qSE1eQvCKuW4ygQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UiysAJpW1LB9oqJ2hbV7+1qGPpyIUgF3RpG6AlSn3QM=;
	b=5HDT4JxY/CUPhA5xBUXlhVzkNuxctTbAOHid8/z6adow+PJ7blc5NeuFjK8J3/EdNys6
	 PXo7P7Fa4EvWKGkCs/oO1DEGkVjdCh1cXOlDtIo8R5AoV2PjDvn0Y2V+GqSyMAl0eGl1C
	 EJvdNMkVKETcU/pw7At0vaPBdOHHxqcmsOQyBpOqi/a9uCI4X+/QhbydD2eHQ5hmm8H2+
	 LtztzNUckCq5rQQxbBsGWFE7Mf5EQ/1K2nIzKVHBy1XAwyYkP6pQk8bUnqJ0Z7cGhh/uR
	 /nW9mNF5FL0o35R5iRMoMlJkWpSH98Z2baUCifxLgqnWrjpBH+4L1Yqz/QaYvASHfxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMVHAiCs;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D86606A33C
	for <linux-sctp@vger.kernel.org>; Mon, 21 Dec 2026 00:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8D86606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMVHAiCs
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so5508059c88.0
        for <linux-sctp@vger.kernel.org>; Sun, 20 Dec 2026 16:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797812157; x=1798416957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UiysAJpW1LB9oqJ2hbV7+1qGPpyIUgF3RpG6AlSn3QM=;
        b=yMVHAiCsP9pqx7cBNQbZqHJeFd3EGMU5mcvZ5u7U8N5D4vcB05QlxNrkkZlmqWVZBk
         P2t9wAe5nXdKiTePDXyXFg5X0s+2s+yjO8Csbdk9mzVKCJ5e//tVUZbYgND+ROvXiWCJ
         Sr2aD5mJG+h4hM+r3eMvclV+51VIMCHUQOShjHj13ew6+B/2jGMPQatIRUp63cw/AtLd
         82JifetZ2MR3ZC0ZRgSXr8hJwEQAwBkHcYnStnBNW7e5yJ2yGOLB+BBGeicjqBh1YvJ9
         NWayplthvxqOdfPXnUfUBrK67hZroMWdHR8sHmnhHF2ATcAYhM3tOE0Gvy3qX8gM3AkI
         gLWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797812157; x=1798416957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UiysAJpW1LB9oqJ2hbV7+1qGPpyIUgF3RpG6AlSn3QM=;
        b=YC3IcHxCq97x5uxQPT4z4uVcCsHtLrvE0SCjZ46yQhpdFgIVdO9sptgAsAR2Ni8f+I
         VlDO7QKbz9vCx5Z82SBDRAvueccrvZSvUUVe1JdQxWLc9rEkZ/DC18OPLPhIdOsk1V1f
         JFjC/2sz32pf0i8UnOLZzgoMT/9SmN/gcTqTW7ThvFIXgPWfWJWPHq2RJtlGCPEEIrLt
         Ozl/w8yRwRYPtHYR/mgTC88i72Qxur1RDPaX0bDfzCaR6hwBEm7pXmlI0OWvA1ubry6n
         obyd0gKF+vvNvl/NITGCo8SGDL8DR7sVUBA/Hdjc2ZFgwki/zBLVzJvH8zUH7n/4H/MQ
         uq0w==
X-Gm-Message-State: AB4q+uEEz59E6K1HyOWUjlrTqQp2IrvwokC//wfYs5TE6JcOaz7MHVT9
	UTSieOEpjAq2TWqnV2FfFXewM7ehnfTxWigPLFDswSfZoqC7fSIKfYq9
X-Gm-Gg: AZFdTZcwSdIXIj1iXBXmwCMVkI1JARLobfTxSJlenAxD2Mpwq4vzPAPh+fRk4JUGSez
	OaCR2qjuIVQ5B5LhSRXvWqm0L/vlZRoKHFdLgi04aaH68frykbZ6d7iPr3RcfrAYLeAiNr+vDvy
	jjgXz8Brk48F3qVH30TUypN/4FXqOFSPujtfB8GI+Ht6Q6RIpTkny77UyUO5FsMIqL0wPdloIJb
	11hthbHOEG+N8aFCwIfb642sDpSrkJlY7jpe/JkDHIECYbmmqSl8KvI9Ur3qokG4SOzYvil2vEU
	Ay43AH3li4SHP4BRzUwX6Kk2uFZbHegeHw2Vy4vBBHevmg4fiNRG048aM+fxf9rK1Oi50ZzV80a
	e2RTvamtUc5QnHUh/e6mjQlkAubcxepm3cXZk//k68Js/tevyOILIkUds1zyJpAatfyTH9c+3oN
	EiDZNGjlxcbmSTcgH+SkqpSh0aTtZq8m3OKXvl1aIZgo3zOzeGCMUD5UeB38DB9+Czx0qD7Twfh
	ljSKr09hJUlUnhizeVV8r7EaAkckUSZgkS35MXEGboCl3aqAUG+cI8oqErH5ktpNzkhLHK5cuc9
	Hl+mDLehDeqTTWsGUTfZj+MHmYPkn0aWmu370RD0nqinOCt1+a4c3l7qCA2ND9mRSQvaFOYqH+j
	zHBra7Pj7JAcn6YoLAuV8uOveaqSc2QfSLf5MP1qFwJKb9tUobpxq8T/M+iMZ2agQk+HLF0ul5s
	4S7Q==
X-Received: by 2002:a05:7022:b182:10b0:1c5:6023:770d with SMTP id a92af1059eb24-1c560420172mr1314271c88.3.1797812156779;
        Sun, 20 Dec 2026 16:15:56 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm19239306c88.7.2026.12.20.16.15.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:15:56 -0800 (PST)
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
	Austin Schuh <austin.linux@gmail.com>
Subject: [PATCH net v2 2/9] sctp: restart RTT measurement when the timed chunk is abandoned
Date: Sun, 20 Dec 2026 16:15:44 -0800
Message-ID: <20261221001551.3139473-3-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221001551.3139473-1-austin.linux@gmail.com>
References: <20261221001551.3139473-1-austin.linux@gmail.com>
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

