Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655668;
	b=kYm9kYUWt1Arw63kjk3PbiZViOboUGVLT+NI6tXRSVBDI+FBlH9KPOsNs1Gz21JVrDim
	 JvzINvRLLsd5g6nuPVZRzHAKy6uIZ6BErNSHT6wP1bpUztAJ9DavqN2+zrbY1NvKjSKm/
	 EJHvsRTPmbcOIKwv/ouLO3NhF5g3yhjkOkUHQVox7F9TATm9Jo32aY5xIifwNGRgUb6kC
	 l/3Kh/CPulhix8FSRN+nOO8IVsV6MFWAyq5pX0HXNk3tvpTqpDnb8XDEpaqzvDkahKPDa
	 U52PrYSUWzGZRFKhhl+N3EKLyn97ppBgBM9UFaIxUbMePmhkDsZdsiDTa0qr9hgoghw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=663jbswjo8xnidY+UYuI3OboMAa2Wju50/l2lPeTvI8=;
	b=bOAiSPik+XMlFZlaUVw/khJQgczLt8kvwdMcSlbVo6Ac+IlnWfcmOZzwRLAwvhhfwgbQ
	 RYPVLPeMxJ9HyEMpjez9pqmg+BfrFAeddTbefbNzKdqXteu7TTaHLgu/8nIkzaeJo1NPf
	 LvAC/XB5B87Q55tYjAXURII1kxfRXXhM2GRJ9QVxtaFIPC86c3P04m4zocdxMUrO6+4XW
	 J3RjwDipyu77D92SvZn97/6gy7jDi2PDEukky/CGfQUgZKe75///WxLscNAvOfsqD9zbo
	 TG0mh+mMmnBqIxTpp+Zg3AtdLeucYBeZxouJy2UCAKj61Dh72cOb4YDEnkYIfS+r37A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vjq6pJV1;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298C2606A332
	for <linux-sctp@vger.kernel.org>; Sat, 19 Dec 2026 04:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 298C2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vjq6pJV1
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b997ce4123so708838a91.1
        for <linux-sctp@vger.kernel.org>; Fri, 18 Dec 2026 20:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655667; x=1798260467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=663jbswjo8xnidY+UYuI3OboMAa2Wju50/l2lPeTvI8=;
        b=Vjq6pJV132CvJ4uOhqUbks2s0jxzl7plUZwz8gY7U9c8N8T4o6cV/jjA88Eg8+dTEP
         KD/FZTifFdImeDKqzIhsae6KVm3EoPg5gpAq/r3iDt0k0KjjWtbr+cO59HEXFlQuo4m+
         k74uZns3HkEgS5eIz4cbqvbEtgUOaSj6ZgKPWcT3vvAdQKP4b3VX2N7zSAtj//F18ceG
         cFPjf44VI5ZI5VsDCJl8s4omto0MxhhsTl/5Tg2SlJSu7vq+IzAFwAE3Td+hNEEK9aFV
         AeduNkENdDcLf2QYDXbTY0N+fEZ75X7f4QV3F65WC+jkOhJkhMfpLrXtWGtB+/1ZoOJS
         I3Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655667; x=1798260467;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=663jbswjo8xnidY+UYuI3OboMAa2Wju50/l2lPeTvI8=;
        b=qmpxqvr4Z8hOC4JgFe7jNXwUZi1AZO4Av12RPThiZ6cVHSv1BTDqq814F24/vpJF4E
         FVAWDNicrA9an5YPC1SDBlxIle0tujFcHhlZ2bO2U8Gy1AMQEI7h5qNZZjyrkpz7sAFD
         0iNsmWLh8bwt0uWtoOhT2c0WzafXV+JiDM8waKmX6BskPNI3jzQ6cmoaqZO9XOBY4s4G
         qQZCxxpYy4cOSvJEyYA2wXM1Xm4xuyVydbtGQ5RlWpzNQHgtjkmCI7+aCfXyUU3hdk+0
         6uBt3gtzlGvRRKVl2KowgnXBAnEFyyiKHfiT0Mwnc3bCnnbFxErSpcF17uJ7/hFAbulk
         3IRQ==
X-Forwarded-Encrypted: i=1; AL+hErE0TqkTI0G92Yt9+N8OsmDjkrkHmEWFSOTtzd1INmE18EXedoWjXJEq8kRXrWRH1MAzxiC/9Y+DrfKy@vger.kernel.org
X-Gm-Message-State: AB4q+uGj/PUEL3Dp8uckVLYCgI1y9UUPu8DrxwZgtubFpJUHxVhjJcvp
	O4N6jZWEhSnteO6U4VhpXbf0RFLm5MW4W0fijRLjjDwanvjqK7xKq+TT
X-Gm-Gg: AZFdTZepn5/O5z2TZ4PZbbwgJPnLHiWzRgRYjg6PIR4AtY6OVDBpi2NLFYx0D7HCMTw
	ge/9KRPbgSpaNZtgSPooPZ66kiAWAYviWI9jH+e17ojLRGuEgnG6yvs+84vzkRBZpZG5OFanT7i
	LG6IvLLPZc2+U/2oGA+ZqDv2FMxvjHF1wuZfSN7NngnNt0TmH+Z/2bTzLNO7lkAPsMzkaoLq8Jv
	30NvaH6hCnxA0EpjNG8nXcndwbHhTtZEb5LbByhTvLZ3fjAzZp4nzMz0m+er1FGiGUDbPSQMu6X
	w7y4NkN1qKQLwELnMBZFA+G5/33d8EvB+jyZ4uWsFlYiuqhc2ODDwXS+GgucvDw6Izlw0BCBjQ3
	GsE7Ezt1HliPg96IpFXgUFAYtF2Dlmfykb2Gbb7mpHuQPFpD5xiElPjiCua4ksHyH+DT5hSFJII
	QX3GhdC/UgoenxXPv8P2fjdjCUJqdzDlJD0+5/3u81MHrXjgDUD6YiQRVNG9JoJbz0d1k/OspV3
	uUDin1HPfrgKUlEDXWSjZQp/Hkbjm1D0mobtp9Zz5FHWneveU3Pk16zW4e0z+Ou7xGiyuDF8bJd
	VqUTNuzKDfFQFOef9zJh1QCjyxJjeyEk7+SGxcpoAgRfZx82DlXmyn9Swus4
X-Received: by 2002:a17:90b:35c7:b0:3b9:4bf6:4d6e with SMTP id 98e67ed59e1d1-3b9b4492330mr531376a91.63.1797655667436;
        Fri, 18 Dec 2026 20:47:47 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm505872a12.21.2026.12.18.20.47.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:47:47 -0800 (PST)
From: l1za0.sec@gmail.com
To: marcelo.leitner@gmail.com,
	lucien.xin@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: horms@kernel.org,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] sctp: include the last complete chunk header in OOTB scan
Date: Sat, 19 Dec 2026 12:47:38 +0800
Message-Id: <20261219044738.3926117-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The out-of-the-blue chunk scan stops when exactly one chunk header
remains. A final four-byte COOKIE ACK or SHUTDOWN ACK is consequently
missed and the packet may receive the wrong response.

Continue when a complete header remains, while still excluding a
truncated header.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 0ead60804b64 ("sctp: properly validate chunk size in sctp_sf_ootb()")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 net/sctp/sm_statefuns.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
index 6a4205d..c319a6e 100644
--- a/net/sctp/sm_statefuns.c
+++ b/net/sctp/sm_statefuns.c
@@ -3799,7 +3799,7 @@ enum sctp_disposition sctp_sf_ootb(struct net *net,
 		}
 
 		ch = (struct sctp_chunkhdr *)ch_end;
-	} while (ch_end + sizeof(*ch) < skb_tail_pointer(skb));
+	} while (ch_end + sizeof(*ch) <= skb_tail_pointer(skb));
 
 	if (ootb_shut_ack)
 		return sctp_sf_shut_8_4_5(net, ep, asoc, type, arg, commands);
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
