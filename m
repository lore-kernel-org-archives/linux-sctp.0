Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651686;
	b=CVI6IREy5eQOGGd7tffm1rsoK9NnoeelfGV+QO4qgUgN0HWAhwAe2eOnXYwtbfLaJD6o
	 uxtLXBgTxbrA0VpvIpxC6b2KjjLuDSftxOgYVp60B0efZ9sSOAL+TH8URzAqE/GEGq687
	 D+3aPMeAQnHCrAcjvF3M0iJzppUHBLfeycGPo3p3QeUSleiAq75LP5RgkCITehHw1rEyc
	 5FSAvtIrJPzRZYlfgAwbgO659vMSpb81OTK2HD45AoDsGTbVWMhbM+AjqM3Asc3ZpxaJ1
	 g/z8deujh4bVbY9PsKg2NyIRHAEwVTO7fpGRnSclYy2n1w9dbu8XU3f/imqagdEzP5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Il6KY2aXY3fdZW1UGVlSatG1HLoj8nkTAO7pECK2bGA=;
	b=UIQPHhDY3+zsM4LWuCw86YSQg+r5p2wxUP1C9QHmsgurvhfbycp4+XiB47ZEYxkFrJeJ
	 d5gtG4DDlVvGb2fLErOLPNN7PlfNV2KJ7NEIClg6QDalCM21LoZ7uZY9x0jVO7l9MlTLy
	 A84SLRkdgPnV04dLDpy4OoiDplaFdinhybmsd7sGxe1ib+V8MivPbq395dChw0PzalUYS
	 xt0/gCJEg0QxLDLAj8ewIfDdC0uffyeYbMY3owZSyGn47T7Rd7QwspZl4O0rLFdj5bCeo
	 NaS8ZFmsYzstLbmg6PSTBqeScHsJXXC/JXWOZXOr9nwgR7RA0Jxgu5DgGL90IweoeUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tl7gCuPr;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB240606A686
	for <linux-sctp@vger.kernel.org>; Wed, 30 Dec 2026 17:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB240606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tl7gCuPr
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so3104337a12.0
        for <linux-sctp@vger.kernel.org>; Wed, 30 Dec 2026 09:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651685; x=1799256485; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Il6KY2aXY3fdZW1UGVlSatG1HLoj8nkTAO7pECK2bGA=;
        b=Tl7gCuPrmBsbda0gGSQEZf3aUmlR5jylsK5wZoKdjDoiIqivnDtM6n6TPpF65wmay2
         +pnyJJVGN4wj3QzVwRLTG2w7L+RoDmlmUOdDz32I4SJrh4jobaQUHCEDbR7wyUaLnidv
         qrgTeQYii4/5vxsgDZQGtvwTbbx6CPgv66VQZbeWoQGq+qEG3iYKLWGSUWquIa/VjeFj
         1Q8ZBkGIKoqbTWVdnXwaJlus3mhlpwvSF1zKTpdeI8BOJMCyYi3hVrxftHDNHpKfyeBh
         KH5Vte6GQVa5beI4zKOh5ye0uHFBIPDYQvA9KgJaTGluPagYGna5SHE2kwK5EjZwB4Xu
         7ZGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651685; x=1799256485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Il6KY2aXY3fdZW1UGVlSatG1HLoj8nkTAO7pECK2bGA=;
        b=HLbm5jp3jwZ4xSOX2WqwfHIgP8IwhgKKMqeYk4n+dH1EgG2HYiwCL0ShiEWDvEcSXh
         xoLYWxcsxGoruh5xWurQjC5MSkQg2pqtrKrbkxLDmJHeGoteTPOGksitTY28wWzS8TcY
         9lLRRwC4o1gtHMtucr0AEUevFPLVZM47ZLdNAms9/1I1bGk6WgpTpwlGChsidJNui/9s
         JvY+1pATUsVPCaY1Gza4WlBtrMHX0OJYt/tupuRDiEQ2Yy/pka4JlaDy2sQ3PIbIRU8G
         agVHJ6+hGrRi5p6wVcteBmuzn00p5M4y8VRXuakPyjOk/XHhigNYE7Rmdily+DUUFQTZ
         5eDw==
X-Forwarded-Encrypted: i=1; AL+hErFOpZ7s6rcJwtKigVMtqG2/cRWZRMe4l51V20puwrJ/OyWckfk904hogPY8F/CJiP8LOKrhUpo4e6EF@vger.kernel.org
X-Gm-Message-State: AB4q+uGZYH1XEwn6JlYQxzMLVwujcz4zjEBGfMZybSL6FLdsM3KyiRUc
	irCbOTsQ+kz/bFdE4JqcRxtsSlmPYBAbKklBQU/m0eR2JHYulC9wPWDw
X-Gm-Gg: AZFdTZd9xCiWigEobbGMN4ZfdpOzvFt6kXTcGOcK5xr37MJY9Jy/VYWZFuhEP5wGX1e
	r0GqFFUVTz/ecOzIFZuRDZMOrw0qnjJjFj7E7xah0GqvSrWjW+ShgopSM9BHfShxJKdaSXl4620
	x1YY0B6yERvpWHzcuf+sU0XvCH4lXOiu1tEiMj6nmkam8s8i9CoqLazPXENI2OWdocyEfQoRz6G
	1jzHEC/1D//uJ9IACnH/l1jBH0YbbIgwpgE2ESnq4HO0PSwW1bqj4JMxth34d+HFV5ZwUDKez/p
	zWkzLlEca+tV9i5Vm2uPHgc2xafBqXkmDkD3ep9b6MsX9R0Alzf/s7avc6+7BqD6zowNXhcis67
	YQ0D2PC7QoWIavpkAZL3K0qbFWSRmHnSRgGJUJ9RoxsjuR3Z2fNQrh6kP7EjDL7O7Lg17CEv2Jq
	oltYLHStsOWOGg24NuV4k0lxZDhm4vbWXthu+08hkDXCPvQUU3vCuLqHz+YhdSgYI/600rYt6xm
	8U/RQ+LAwfS2TI+YVGwBmHSaWIsSRiLxR3ze+0CZdVnf6bEsIeFzVABrrZw6ySxr84Ic1c2pujN
	KFRDmO/5i8rYMaiojDf1xQvDWm4K6v8JkmhSeRTmLOzRQTxNE5SV
X-Received: by 2002:a17:90b:4b89:b0:3bb:aac9:f8ad with SMTP id 98e67ed59e1d1-3bbbaf8e6admr21757249a91.7.1798651685017;
        Wed, 30 Dec 2026 09:28:05 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcdd41d7d7sm6853644a91.16.2026.12.30.09.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:28:04 -0800 (PST)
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
Subject: [PATCH net v2 1/2] sctp: start shutdown on restart in SHUTDOWN-RECEIVED if closed
Date: Wed, 30 Dec 2026 17:27:51 +0000
Message-ID: <20261230172752.26618-2-w453y.me@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230172752.26618-1-w453y.me@gmail.com>
References: <20261230172752.26618-1-w453y.me@gmail.com>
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

When a peer restarts an association whose socket has been closed,
sctp_sf_do_dupcook_a() starts the shutdown again, so that the
association doesn't go back to ESTABLISHED with nobody to use it. But
this is only done in SHUTDOWN-PENDING and SHUTDOWN-SENT states.

In SHUTDOWN-RECEIVED state, e.g. if the peer's SHUTDOWN came while some
data was still not acknowledged, the association is moved to
ESTABLISHED: the peer can connect to a closed socket, and the
association stays there as long as the peer keeps it. The socket is then
released in the wrong state:

  IPv4: Attempt to release TCP socket in state 8 000000004656e14f

Start the shutdown in this state too. The state of a TCP-style socket is
not enough here: the peer's SHUTDOWN moves it to CLOSING, even if it has
not been closed. Check sk_shutdown as well for these.

Fixes: bdf6fa52f01b ("sctp: handle association restarts when the socket is closed.")
Cc: stable@vger.kernel.org
Signed-off-by: Abdul Wasey <w453y.me@gmail.com>
---
 net/sctp/sm_statefuns.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
index a8ec7f9753..141bfd78cc 100644
--- a/net/sctp/sm_statefuns.c
+++ b/net/sctp/sm_statefuns.c
@@ -1985,12 +1985,16 @@ static enum sctp_disposition sctp_sf_do_dupcook_a(
 
 	sctp_add_cmd_sf(commands, SCTP_CMD_EVENT_ULP, SCTP_ULPEVENT(ev));
 	if ((sctp_state(asoc, SHUTDOWN_PENDING) ||
-	     sctp_state(asoc, SHUTDOWN_SENT)) &&
+	     sctp_state(asoc, SHUTDOWN_SENT) ||
+	     (sctp_state(asoc, SHUTDOWN_RECEIVED) &&
+	      (!sctp_style(asoc->base.sk, TCP) ||
+	       asoc->base.sk->sk_shutdown & SEND_SHUTDOWN))) &&
 	    (sctp_sstate(asoc->base.sk, CLOSING) ||
 	     sock_flag(asoc->base.sk, SOCK_DEAD))) {
 		/* If the socket has been closed by user, don't
 		 * transition to ESTABLISHED. Instead trigger SHUTDOWN
-		 * bundled with COOKIE_ACK.
+		 * bundled with COOKIE_ACK. The peer's SHUTDOWN moves a
+		 * TCP-style socket to CLOSING too: check sk_shutdown.
 		 */
 		sctp_add_cmd_sf(commands, SCTP_CMD_REPLY, SCTP_CHUNK(repl));
 		return sctp_sf_do_9_2_start_shutdown(net, ep, asoc,
-- 
2.53.0

