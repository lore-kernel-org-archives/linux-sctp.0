Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326888;
	b=zLRQ2DvikOI9NBqUlUfHffwLJwOvujN0AoXau5kkkp9aNrPdTjLSufg9wM9qzyVnsxLC
	 fwrI1YeWZ3Ut/B2BSwiBibUYw7wnZmBE5Pj3jk4cHyIH/KMkBnowAILwiEpwlkQpLzQyV
	 fu++t/+bCI+xP7l8G8SW4nrofZGmA5IJ1mPZp51BDIYxfbDauobfixRz76IbzVztpMw1N
	 ws6naKJzjsug0U3MrpGxUzvSTHVcJ8gJq7DLOggoLzG9QSEXBiCPPQ8R5H0IBBP0s7e5v
	 DwdmQbCZJjcOJvz4XIwKoaOCi1rQpg3tTYDNPDwu690NPzNPj4oUp6kQbXLsz5fr7Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ESfew9tsPb7WL8V2y1N62OWkIbzIjMjpcWq8Fhj6Xss=;
	b=xmhQN1IU05JFqMPDDlcBNtvBF2FO5+PyTpB7AQ1aRLjorA4YCWoXjpCI9uxnLHJNgxhg
	 UH8dya5CQpYuCdBk6nFRjsH460k7HKZ5wMbNyByAjGM2AZzU7i6miPUu/W1V9XPZBQNXk
	 mXPDuJUdOEZ3/bAfgmJVn3efrpSzrYtROWUYTrbg7gkzHKLDTiS7SxJMKNnniuOxrHm3d
	 FWxIol2v45e11t3votWXLswc+2+qqr3bW8YhJ2McKRm92qqvLaGUoYZIRrLCYAX9YJDY3
	 gLh87nZtzvkU7eXbDdgMMjwN8HZVEfwgQ3btZoF34Wg54pB9AJyXEap+sizo/onn2RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWMJDLlh;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A2960A261E
	for <linux-sctp@vger.kernel.org>; Sat, 26 Dec 2026 23:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2A2960A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWMJDLlh
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387486ad5abso7854078eec.0
        for <linux-sctp@vger.kernel.org>; Sat, 26 Dec 2026 15:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326887; x=1798931687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ESfew9tsPb7WL8V2y1N62OWkIbzIjMjpcWq8Fhj6Xss=;
        b=UWMJDLlhLnuiAY2LG7N1GWbwQBAowU9tHM7mOytkVggzEGK40ANdWoZcwza/Byu+Wc
         mtq0NSFH92KOgwJJgXfh8hZgjOeDy6cIYvqYolWeyGGcDUsYHK/lL48ttd+EX9Qkvre0
         Gzr65+eUAdlhnO55lEaWWGSSxgBIcGIS0etDRktlD3jJhF5FQnR+kFjy+Hfo+t5VqLtZ
         a0MpCRZPPJZYVzmI/58rqsZcPzFMHNPRRSAab6/EJxbNhZwOR7rg1cqVt7GfPn0W9bXf
         mh0bhMw+5rvef8fRy6MjyBxd7rugi8G4DJfwKZAeliyZ3uEB2BIQV8AYhkpUXOPW3wls
         hc+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326887; x=1798931687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ESfew9tsPb7WL8V2y1N62OWkIbzIjMjpcWq8Fhj6Xss=;
        b=IQr1zKspP3oYr+LaqKhsKBULQVjyPv9XdNt6klW2a8miMHNmh4E9fG/3LXjS8MVxMo
         0ozRYai2FVoIXyXKschPf/dlm/hRJHvybGaBrHOuIExu4zUkZNHKnFPayUerMXCokANs
         Gp5Gs9Hqg3FR82p6mejPftrOdZJ+8f7WPpqb28di5qSI5gzYDR9F70SRpjIaFxe2ineG
         1IKAVFc62IlrsRm5OiORYuDNd7rVtrYC9WoWPyDn2ckY+RHAQ9sgVazjvS8gk5RZiQCZ
         oY3O2aEjnInkI8RXlubQMtYggpEbjczhp5iYqUh/Biw7ZpI6/x37pycJcsnT/0xsGPuX
         IfwQ==
X-Gm-Message-State: AB4q+uG5z+OTQi12oi/oLpgeZBlY5ekOkEDjhgPFChPI19W8gHRkVjyx
	neppYXZC54mYYQJHtIL0dWJVldTuLx2l9zsLLx2nNPfadqUXkLffQSho
X-Gm-Gg: AZFdTZfUi70RL3JHOY7/zWiKBxvihDVLsAAMiZloh/ed1GSGKei6JC0dN8m2z40EisF
	4JgcH4r0MYLruM1F6U45bv6bPv/QC0I1l4AkVG+/WAvd+w1+cAtZriqXPbslaT53N81YY2HuT3a
	HlWQAgKL67bQHMFq+Tqxnl4PIyeZ9pcGgzGgcmVvWx4kbxEQmtc6ZyzMo98o8lTNRmN3XlYF+Ny
	g5SRXIOTWJWowrJ/g6MELOlfNq2kI1TT2E8k1ep2xhJVgO9LKtMqc67KFbNMOaFaOs+QwAHgyri
	VMgaSMe5Be5gpukSxRAPCkt2r8YEuewyfLHsWmAWkXNeb+x3hmUSWqBaBFG55ofYBY/H+DTi+wT
	ssFS/nlZjDfuqrz/x7oAsrfHaw7+10IBlutb2segfyD7MMZfS34qnR7OuYLTo0SSyQFCJpvUBRG
	ksdjNnDngOKH4n/fk6uBCZeTi/O1okkTUd2mM5DOQo55/9ipem0uZ7zqhN7N3mz4ZbpGT3zf7y4
	f4bB5u1Mm18lH+rtN6QGIbhXYJZMhQ9zk0jtlT1Ltbhy+dOYFZoCVKgKjATuV9AOUUcWzY2TjGL
	Rne7i7L1duLFyGpjePE7JOEGbRVHq50nj0ItovI8QLKH0ZBqY310J29tKWCP61pQ7QxTwR2gm83
	MzW26itLCggwzfp1kGv53HX3PWSRUS8bVGxcMlxI0kWRJ+QS2emjLrTjkdBnAlU3/3RmFRvZoEc
	wTORg49/BJxGWzPgS+0F1H9tk=
X-Received: by 2002:a05:7300:434b:b0:386:b494:864e with SMTP id 5a478bee46e88-38b277e6304mr22199188eec.15.1798326886765;
        Sat, 26 Dec 2026 15:14:46 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm10252859eec.19.2026.12.26.15.14.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:14:46 -0800 (PST)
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
Subject: [PATCH net v3 06/10] sctp: end partial delivery when the association restarts
Date: Sat, 26 Dec 2026 15:14:33 -0800
Message-ID: <20261226231437.304988-7-austin.linux@gmail.com>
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

If the peer restarts the association while a message is in partial
delivery, the kernel stops delivering data to the application, unless
I-DATA is in use.  The association stays up and the kernel keeps
acknowledging new data, but recvmsg() never returns it.

In partial delivery, the kernel gives the application the first part of
a message before the rest has arrived.  Without I-DATA, it holds back
everything else the association receives until that message ends.  A
restart frees the rest of the message, but sctp_assoc_update() leaves
partial delivery on.  The message can then never end, so:
 - Whole messages and notifications, including the one for the restart,
   stay in the partial delivery lobby.  Fragmented messages stay in the
   reassembly queue.
 - With fragment interleave off, the default, messages from every other
   association on the socket are held in the lobby too.
 - The held data uses up the receive window, so in the end the peer
   can't send either.
 - Only a FORWARD TSN ends it, and a peer only sends one if it uses
   PR-SCTP and abandons a message.

With I-DATA, the kernel still delivers new messages.  But it never tells
the application that the rest of the partly delivered message won't
come.

Fix it by ending partial delivery when the restart flushes the queues.
The abort_pd operation does that, and sends the application
SCTP_PARTIAL_DELIVERY_ABORTED.  For I-DATA the event names the message,
so call it before sctp_stream_clear() resets the streams.

Sashiko's review of v2 of this series led to this.  It noticed that
"sctp: only abort the partial delivery a FORWARD TSN skips", later in
this series, stops a FORWARD TSN from ending this state.

The restart_ends_pd and restart_ends_pd_idata cases of sctp_inject.sh,
added later in this series, reproduce this on net/main.  Without this
patch, the kernel delivers nothing after the restart in restart_ends_pd,
and doesn't send SCTP_PARTIAL_DELIVERY_ABORTED in either case.  With it,
both pass.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 net/sctp/associola.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/net/sctp/associola.c b/net/sctp/associola.c
index c5d520c8d799..0c9e0740bdbc 100644
--- a/net/sctp/associola.c
+++ b/net/sctp/associola.c
@@ -1135,17 +1135,22 @@ int sctp_assoc_update(struct sctp_association *asoc,
 		asoc->ctsn_ack_point = new->ctsn_ack_point;
 		asoc->adv_peer_ack_point = new->adv_peer_ack_point;
 
-		/* Reinitialize SSN for both local streams
-		 * and peer's streams.
-		 */
-		sctp_stream_clear(&asoc->stream);
-
 		/* Flush the ULP reassembly and ordered queue.
 		 * Any data there will now be stale and will
 		 * cause problems.
 		 */
 		sctp_ulpq_flush(&asoc->ulpq);
 
+		/* That frees the rest of a message in partial delivery.
+		 * End it, before the streams forget which message it was.
+		 */
+		asoc->stream.si->abort_pd(&asoc->ulpq, GFP_ATOMIC);
+
+		/* Reinitialize SSN for both local streams
+		 * and peer's streams.
+		 */
+		sctp_stream_clear(&asoc->stream);
+
 		/* reset the overall association error count so
 		 * that the restarted association doesn't get torn
 		 * down on the next retransmission timer.
-- 
2.47.3

