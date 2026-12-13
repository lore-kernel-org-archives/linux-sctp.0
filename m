Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196301;
	b=zLRmrfopG7K+eRbMwZo82p8eq6flH9d+c6rraljMZYSG/S01tFKyQWRGfre8mTfR4eHo
	 JRyfV0LNgBPxaoscIfvWB4IsMmJphWpy3jSxKTtDo6LOCUXQGhV0OthgcAHiE4mE7uWcN
	 WhchoejfjSH2SdZ1HfBczvUEPxbRs+1c3TI0Ii+uaiCm1y0+vNxrGJzz2ST/QnE//Vcr4
	 qwGK7EbqwHAiCKzxPqIvB0UZJWl2VjMa3S2lCdlpbwjXnX0BP0dUs8P57qJiFKXE/Ar4A
	 zZz80BpcKeXpecGpDWMgrQgNSfWmBIy1uUA+YNV5afg4yD5Nro4dmux9uvLwI7lfuGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XyKLnvCEW96h3gZ3CrAV22si5vut0OEKcr9MPLN58GA=;
	b=x70EYVqx1xVNxlEJP8o90H3wXdivrH5VPXao1cikvQ7OlBPpUoNvp1OJgyYND6pYknvl
	 EFT7zS2NL8XevUvOdvtaR9pEVwQxgJXc+NnDpqyKJUpGz78BEZ7IxGIXEsQCqjeqCe0ic
	 oUP/LX0t3WnOxKkwjxQaIxCWmmM0dOW31Rj3voJqsFCZ6pwJIv1rl9ibfyL7QHWm2x0S4
	 9YyFKxY7TOZSuayCbImjzpOyQBEx/e/Ujo4kiMzRKY3mYOY9FUkz523KZoUwhRRZas3f2
	 LW03erkidsR6XoPo2GKAcWpEd5M/JRCvuL7xOqDGWlrLER7KwlzIWvqki1R1TeCfD9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=il4KiKvs;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26ECC606A33F
	for <linux-sctp@vger.kernel.org>; Sun, 13 Dec 2026 21:11:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26ECC606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=il4KiKvs
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3866a784546so3493898eec.0
        for <linux-sctp@vger.kernel.org>; Sun, 13 Dec 2026 13:11:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196300; x=1797801100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XyKLnvCEW96h3gZ3CrAV22si5vut0OEKcr9MPLN58GA=;
        b=il4KiKvsazOhrqA+NKMNR5lOurU1a6AWgZbZbksd/RPtMX8W+2cXwOPMt4n7OFrsZW
         xx7H2zQVdY84NUlwfMxd4Xp3ArFghqkyXzKtW8njR2Pv6L0g4D5Tmr8eSgq2jaOHnXrR
         depTbtXEY0JY9CKTsMcc7oZfdsiSGC+xvUvXmt+0eSzGcplbO0szzHpjZ9HGomWC2YX3
         J6owRDx/2mS+ikQrZYzd/isMWPPD7Y5G5Ph5QxOpJiOuj4y833VVuNY/ToxkElSQfxis
         t2F+vQ1MQiNk1YEtdDkvOi32kg+4/b92sGI4Ic+9LwWJddz5YiFAkJ1IxDlMWixB7cLu
         n5Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196300; x=1797801100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XyKLnvCEW96h3gZ3CrAV22si5vut0OEKcr9MPLN58GA=;
        b=BdD12QobelpBtuMGWx8z/Q9ReKBtx2mCWZUeF43FFLGzC8Tj2J+9gQM0ejrBDQPSrV
         XGQUsqcwYGKHvXF9Rx12j3T5DoS9V/acTL/pBWDc0t1btg23i90NJWZ+sRtpzoXQxtu4
         J0yH4N0/JywB1NkwPmNGZyC7Ioo6mIxQ1r3BYECqvClwJLPjmZIlmB8P91HaK+qEPKNk
         5ftEMNwqLBWXdZOzn2EnOqVL3kAjEIoERwzbgLKJ9YNFMma0loV/gVILIuIf+HAmKQQv
         2Icbm961Ln6zRz1nJXeqMm3FXMsT5w9nbBCxFa8tjUsXzyWi+uoaUn5B95eN0zSlIrb4
         IfxQ==
X-Forwarded-Encrypted: i=1; AL+hErGkzI5iMZrM28K/S7liuaNWoHEndfFn2qZARlj1AXtifJc6FJG3NJ+/uHVeHkDsAEea/sow5ggrSIKr@vger.kernel.org
X-Gm-Message-State: AB4q+uGqDgUJ75KjmbllwwWWezXD3bL15n09cpxP/CX6sgfJKduUXFjF
	TZbWSb39R/rEFBgyJ1bfiznnAwS8xmLFQJXTYs76Zgb3PZ0U7JTbeeCk
X-Gm-Gg: AZFdTZfdA7o788MxtKBLufmkJ0hNWRjEHuId5xPWhKtPwgFT7si7BvKJ/jGq00IUwBx
	l/f5QcnkVSFmOK0AYDk/DfurldhQFJ6x0ga5foj4aA22bML8RT8Ljc4+Qf+ChwdriU2BF3CVUG3
	oFmeiVrI4WyM+ZCygYWxEZBmu4SjRYzCcU2QXhJTSuFMNjcC+eXqdj4ulQGVpAEnlMBCGNvwJ0V
	y0swzjbvqP/GpBrcNsv92bbZDcuypFMJX0p9IDPJEUn/rqOuQ1Iuj4vw4kpbk4kAxpFS9w7TUVc
	g2wz/8v9cPMkYqDVbhlssM/O/fJb2E9sY8698T9SJ/enx66p0w6nCpsFEYZHOYh1sPsUCN5nOUA
	+CbWxIJBpc62dmEPVIIxSpgWKejh00JehkQ5/CPHAMrq1aeJOIWWfncU2PCkiV0vp9fHXhYojHE
	durSTL+2yueLVYpkzxV+1rPrul4yJyeDbNRf19buMWRtapFY6mn1dO/oNysfEx9l5kD9feWOGUI
	Y1H2pr55j9bnifbpN/sCtl5bDWm1t1cBysdxkoTGmAcRjofhwjb79fxVReQBuuJbE7Rp7v1T5JL
	OtorML4hp6lZ8bujTBsKr94VDrBe65HhADngNDZxef+3VQrK1qG8JxwNiQfRFwi+PZA6Ku+toOJ
	O0UbbdXnnpC8b+IflMNYuyw+CF4ivu4ucRXlg3XLWyhShBWTXa+kOoo/L
X-Received: by 2002:a05:7300:1486:b0:384:6487:b155 with SMTP id 5a478bee46e88-389f63ca50cmr6650518eec.29.1797196300263;
        Sun, 13 Dec 2026 13:11:40 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm23146750eec.3.2026.12.13.13.11.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:11:39 -0800 (PST)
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
	Austin Schuh <austin.linux@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net 4/9] sctp: deliver the lobby first when partial delivery ends
Date: Sun, 13 Dec 2026 13:11:16 -0800
Message-ID: <20261213211121.1036527-5-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213211121.1036527-1-austin.linux@gmail.com>
References: <20261213211121.1036527-1-austin.linux@gmail.com>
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

Messages on a stream with no partial delivery wait in the lobby during
partial delivery, after they've gone through ordering.  Complete messages
wait in the reassembly queue until it ends.

When it ends, sctp_ulpq_clear_pd() drains the reassembly queue before it
empties the lobby.  At that point ulpq->pd_mode is clear and sp->pd_mode
is not, so with fragment interleave on, sctp_ulpq_tail_event() puts the
drained messages directly on the receive queue.  They overtake the lobby:
later SSNs get delivered before earlier ones on the same stream, which
RFC 9260, Section 6.6 forbids.

Move the association's messages out of the lobby first: they all arrived
before what the drain delivers.  sp->pd_mode stays set for the drain as
before, so that it only starts partial delivery again if fragment
interleave allows that, and with it off, the drained messages still go
through the lobby.

Found with a stress test program we wrote while working on our userspace
SCTP message bridge application.  It sends large ordered messages over a
link with loss and reordering added by netem to a receiver with
SCTP_PARTIAL_DELIVERY_POINT set.  On an ARM64 board running 6.18.39-rt,
with SCTP unmodified, it reported messages delivered out of order on
ordered streams.  Some of that was the partial delivery start fixed
later in this series, but one stress case only stopped misordering with
this patch; a stock 6.12.121 kernel misorders 4 messages in each pass of
it.

The pd_lobby_first case of sctp_inject.sh, added later in this series,
reproduces this on net/main.  It fails without this patch and passes
with it.

Fixes: ef5d4cf2f9aa ("[SCTP]: Flush fragment queue when exiting partial delivery.")
Cc: stable@vger.kernel.org
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 net/sctp/ulpqueue.c | 48 ++++++++++++++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 14 deletions(-)

diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
index b3f9bf3d4c02..96ac3490065e 100644
--- a/net/sctp/ulpqueue.c
+++ b/net/sctp/ulpqueue.c
@@ -119,6 +119,28 @@ int sctp_ulpq_tail_data(struct sctp_ulpq *ulpq, struct sctp_chunk *chunk,
 }
 
 /* Add a new event for propagation to the ULP.  */
+/* Move @asoc's messages from the partial delivery lobby to the receive
+ * queue.  Returns whether there were any.
+ */
+static int sctp_pd_lobby_flush(struct sock *sk,
+			       struct sctp_association *asoc)
+{
+	struct sctp_sock *sp = sctp_sk(sk);
+	struct sctp_ulpevent *event;
+	struct sk_buff *skb, *tmp;
+	int ret = 0;
+
+	sctp_skb_for_each(skb, &sp->pd_lobby, tmp) {
+		event = sctp_skb2event(skb);
+		if (event->asoc == asoc) {
+			__skb_unlink(skb, &sp->pd_lobby);
+			__skb_queue_tail(&sk->sk_receive_queue, skb);
+			ret = 1;
+		}
+	}
+	return ret;
+}
+
 /* Clear the partial delivery mode for this socket.   Note: This
  * assumes that no association is currently in partial delivery mode.
  */
@@ -141,19 +163,8 @@ int sctp_clear_pd(struct sock *sk, struct sctp_association *asoc)
 		 * associations that is exiting PD (all of its notifications
 		 * are posted here).
 		 */
-		if (!skb_queue_empty(&sp->pd_lobby) && asoc) {
-			struct sk_buff *skb, *tmp;
-			struct sctp_ulpevent *event;
-
-			sctp_skb_for_each(skb, &sp->pd_lobby, tmp) {
-				event = sctp_skb2event(skb);
-				if (event->asoc == asoc) {
-					__skb_unlink(skb, &sp->pd_lobby);
-					__skb_queue_tail(&sk->sk_receive_queue,
-							 skb);
-				}
-			}
-		}
+		if (asoc)
+			sctp_pd_lobby_flush(sk, asoc);
 	}
 
 	return 0;
@@ -171,9 +182,18 @@ static void sctp_ulpq_set_pd(struct sctp_ulpq *ulpq)
 /* Clear the pd_mode and restart any pending messages waiting for delivery. */
 static int sctp_ulpq_clear_pd(struct sctp_ulpq *ulpq)
 {
+	struct sctp_association *asoc = ulpq->asoc;
+	struct sock *sk = asoc->base.sk;
+	int ret;
+
 	ulpq->pd_mode = 0;
+
+	/* The lobby is already ordered and goes ahead of what the drain
+	 * delivers, which with fragment interleave on bypasses it.
+	 */
+	ret = sctp_pd_lobby_flush(sk, asoc);
 	sctp_ulpq_reasm_drain(ulpq);
-	return sctp_clear_pd(ulpq->asoc->base.sk, ulpq->asoc);
+	return sctp_clear_pd(sk, asoc) | ret;
 }
 
 int sctp_ulpq_tail_event(struct sctp_ulpq *ulpq, struct sk_buff_head *skb_list)
-- 
2.47.3

