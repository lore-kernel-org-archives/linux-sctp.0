Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326886;
	b=2AzInzH4GQNLWIRhDI9t5NusMr70sPDAiNcUn7KY0Cuj6LEXuLfb5CDUtthooztl8vBG
	 fO0Bof6aL6n97kEjH9wxaQ1b7Kp1GD6DupHftGXKEj2vLxmzbVUlmq+KKUsCxmt+FHR4m
	 vXxU103kjr3qWn95fkaWoT0fxiD9va9dhn//fsAniDCEIWx13JP/NiOAQ2h5nD2+j5Atc
	 0O22rVufJ9nSY54E/oh9BbcdJHUJ0Mk1A1HBjobWFCcubNytmIeHBLZADE0UpnvrFmgbN
	 2HNIC8wHAiAy20JfJOdPXOQ4ayvUiBjOV6XYM+pH/wswvinb1w8DUBwDGd2Z23urtww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X90V02EtulvtEyHDuLwybvIM0+R0pjc0e32wHTrnsUg=;
	b=QvECeWHS+mBnzxP8aK1tqNku2YjIMa1iKyOSkWr/XLlzyIVNGhR/q14QA6apwgURDW4G
	 LGJo2wessEGDoC7cmGkGZjFmr7XCQGWrPOfifLWL6zS246Yh4yX98MtmyuVvjmlmpQxT7
	 +y49MpQ0XVxVSWr/wGBsntSL/S3wyPQSp5fw+ALeKGW/0GOje36NjQu5oQFRR9W8/aOrk
	 2HCYJWP6eKUZggaCvXxYD5NJ+/EsflQzekumtyuEgoyZM87Kxa0HasGhQGB6ehTgplHok
	 ceYuaULITAHjjkDy59AUigpVLAMW7Gf+W9HpcD0tf0uYVTYVrlzx5lM8mRneaKlLDdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ng6UWe0J;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B04606A33A
	for <linux-sctp@vger.kernel.org>; Sat, 26 Dec 2026 23:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95B04606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ng6UWe0J
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38adaf3b69aso4503065eec.0
        for <linux-sctp@vger.kernel.org>; Sat, 26 Dec 2026 15:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326885; x=1798931685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X90V02EtulvtEyHDuLwybvIM0+R0pjc0e32wHTrnsUg=;
        b=ng6UWe0J42Gf2u944ObuCCfy8ufEEtjWgCxwghmyD/GQvXGULOnhh2US8GyCkl1b8F
         F+CW3NdzZ8zMXqFwc4ULbRvCQgzX2i2MAmDeGVXOsVtI6nv+SqU4q1Z9FrfGiiWT7QLy
         JoPgK95+I8Jy6ftjoYVyoaWTEveehqUEEM8KR0b448RD++1Sb8hg/ZYxVk7Y1qhysMHn
         W2RAOi9S9z4NWiOBSjo2ClyRFD6x6pnEiQ+I24O7MbaSGPn/TlBr38a3Z0FgihwIs5jR
         vgaD6d7aESkFcw2d4Zay8tKsNEUF39OLEgRAY2jf0BQhfPcHL31f1JUCddOYdJueQnAm
         rb3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326885; x=1798931685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X90V02EtulvtEyHDuLwybvIM0+R0pjc0e32wHTrnsUg=;
        b=j+eRTEZ5MxmvFNdkO1+6i9sgWqP+PS6khv6DiLRYt/q4s3osZe4wmf0GEcjn8DiyvQ
         aFPjacTD/ZlAz5yU3nV56sxviqePbpWHh4xt0aaHz/3rUdx4789d/oy3Um+hPRNcuNA0
         w4GSYYi7H9VSSFCa0XeP9xSbIXNc3GYIwvfyNKNxZExwKv0s2e7DGxtgLMcKUbZ5/hCk
         oRWFtDhgZJSHohovrsjhKOQMblVHA7th2p3gisIH4Aup+SsGNfjhc+CPeicnpaAhsX72
         fcU7dBoNm6r/9yNPTW1pHTQx1qBrQspH6eleb8QCPSAhPfR1lx9jn/7+kVo9Rti2HO4F
         Mq+w==
X-Gm-Message-State: AB4q+uGZ2/9qWQxOZj0bIc1wdOurj/IBPwvX9YFhKHhXX+GOoALjgVVn
	uTCxUikcuZF9K8EJYRI0d/M8M685JhIOtnSEXWuQBJ5d04NOK2e/sDEt
X-Gm-Gg: AZFdTZfL45AAIHPAUqMBgOuECyPy7Hpss5GHUHlx2ky2WxQSImp30kKNk0kTaY8htAd
	ZnS5k1hWK1mKNHuUEUA0YR1FrWy6sWZTzX0yVN3YQFLy/h9uIZ032mL5Z8NLyWMFoslB8GeZ2s0
	ZvH1RzmvDRFZDylE+Ayo7nTzqa8eTUByWdtu6kqaWGwcLbfOWNFCKl5+XlZvJufJjps/je/zmzi
	eqI9nsBin3rpAPN3COue3CohBT61yhqdwpU1SqSa98BDoqoQx3ujbOH9rZ0YEyFN49UxvSFxv/H
	2U6huKe0utN2NKl6gem7FHB9uB2f7QsO9G0VVoEVTjs3KaBxLjKs3vTDf0Nh99FKYiXXh6zUL+E
	FEwsRA1k7FbR76iq5dAVrrCC9Oe1zLk7vhJOiQKjWCTZ59NF7n9CHpOJnEQ3WGgh4Vy92jVGNql
	NSrnPSBa3QYwxQtDWkUFGYcox4trUGjxvYp/+yNKaaVNjA/+3H+T8eSw2yeAl7f9FiqyAj0a/fx
	uFznSIjVS7m40fVMiBGXmgz2Io2ntdjLInUjo2oJAOxRYdaaT4AcFrzGpWyvkr1u/Uh68D9dd58
	WbGiipsAMRIbHro7nZ83DiokgCxaNbqrNtR/auejelFAh3sAP727llS0gSkMl7bW28IwDfruusc
	gYIUHGskr/YzXeMD0rIHFXxnAp9Nu+7V8c2of7jEKzdvIPwTvjsLu2WqwtZdqkTBkAec1euGLcg
	8pZQ==
X-Received: by 2002:a05:7300:80c8:b0:38d:ae9:2fcb with SMTP id 5a478bee46e88-38d0ae936ddmr17367426eec.26.1798326884762;
        Sat, 26 Dec 2026 15:14:44 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm10252859eec.19.2026.12.26.15.14.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:14:44 -0800 (PST)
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
Subject: [PATCH net v3 04/10] sctp: deliver the lobby first when partial delivery ends
Date: Sat, 26 Dec 2026 15:14:31 -0800
Message-ID: <20261226231437.304988-5-austin.linux@gmail.com>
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
through the lobby.  And when other associations are still in partial
delivery, have sctp_clear_pd() report the messages it moves out of the
lobby, so that sctp_ulpq_abort_pd() wakes the reader for them.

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
Tested-by: Minghui Zhang <zhangminghui01@kylinos.cn>
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 net/sctp/ulpqueue.c | 48 ++++++++++++++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 14 deletions(-)

diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
index 04c2c56fcd98..968d73725cce 100644
--- a/net/sctp/ulpqueue.c
+++ b/net/sctp/ulpqueue.c
@@ -118,6 +118,28 @@ int sctp_ulpq_tail_data(struct sctp_ulpq *ulpq, struct sctp_chunk *chunk,
 	return event_eor;
 }
 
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
 /* Add a new event for propagation to the ULP.  */
 /* Clear the partial delivery mode for this socket.   Note: This
  * assumes that no association is currently in partial delivery mode.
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
+			return sctp_pd_lobby_flush(sk, asoc);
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

