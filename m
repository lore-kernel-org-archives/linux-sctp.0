Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798392187;
	b=4HVG4phIfCkhq5jHjp11D/dCznuK4KWNrO93fRbY2DriITXi/3DYsE/cSeXwGAUavzrZ
	 iGQ9kXx7Ol9JDJAJfInz6M0nt7Pnj/uocTAizmoNy1cWAjxY+51sW07U3smSJGzewGL19
	 rY1KWm18mojqQEQeEwnH12xBK+h0e59wi9WP2auTj0iyG5EfRzWxi36h1mbq2dBqAna0r
	 MM9pXb8HXIQ55j0ZB4wcj8WK0XBYn8Z5q9R25dT6leRuLI1WR2Y9P5HYRPwGnzMNwvLZR
	 Ggo6C55FSsQ+AwsEBMOZoHaSj/kP7z2ER0qEAXyAzrHI5ob7TYHx5KgWDq5YSXkUO1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798392187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wXG7SaaIul0tyIJ8N75ZwfHbqi8rOpfxjR7MTtewP8o=;
	b=AfGwJokHnyhQ/0WWiZkJLKJ3giVYb+B+RAm/FIBNQT3VBp8yZ9I541QzXS0k/nnctLwd
	 z+Eon0uwK9uprpVPKuvMz3tEPWROaXSpuVMYD/XEoqUILhjgWGZd7jVqhdUCPE4LrcOBJ
	 3piik6e5R2Jc4J6UGhUJY7WwQg5TJdmeyfnqwDLdlOvjaKpttRNJWTwADQk5W7DUJ9AYt
	 T/X2oQMEoX5/4ZUfmk5+7qy23GqI7GHswxoWtrxVko+Apwo3Op3RDXGxgKhtwEM8A9+8g
	 pD21uqROFndAIFsXxURWmNdyvHoq6t+Fs3XkfwIRKK1tp6WOqrAeTw3kWkMilpeanog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8C5C6ps;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EC9606A31F
	for <linux-sctp@vger.kernel.org>; Sun, 27 Dec 2026 17:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3EC9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8C5C6ps
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bc1dd0b316so1070193a91.1
        for <linux-sctp@vger.kernel.org>; Sun, 27 Dec 2026 09:23:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798392186; x=1798996986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wXG7SaaIul0tyIJ8N75ZwfHbqi8rOpfxjR7MTtewP8o=;
        b=p8C5C6ps42Gwn4cTiz+GqpDMWWwvX/Sk4gZyc5/B8F+zNartGnYzJgFqMjudD7XhrR
         XGpBVzUT8aT6rNFfOGU/pVgyRGcqyWl+U5NNab+QFmOrYawkO3Y/uspmq7y+8kNghHO/
         8Z4T7DF9edfPwUXKWmx8Jt+tsIo3icPPi8woqtrC6/xayij7cmVPA3OcfgpM7qV0OHk/
         IWLlDy81SJ5JC34Ut+bMAUy4fArDOBWuAJwmIvzAOovcwDLeSpO1mTD/BqU6NVXtubS1
         czFrUvJ3M4l0l/uBv3poX4TyIBvCw2aOzaXOVei1drmJV9/LMhAh3PKNCNLjfd0WT59Y
         FNEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798392186; x=1798996986;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wXG7SaaIul0tyIJ8N75ZwfHbqi8rOpfxjR7MTtewP8o=;
        b=JZGWtmYoTlPe8brrjLxeSwtyI9nDvCO+E7VMbyFNmRa/HO4iMDqq8CjM9k3OLOgdlL
         zZ7v2CAcXifIxQkEGGCC5mdcL44snQ8ZevJel2pRytEBv16XGeziWai0DHpv15L7dt7X
         QsjVPCgqCXYEM7VOPUSlMJuG2kvRc2U4z3CPtsVjK5s3V8/0F714i4E8EpaYBZ1epUrV
         05rKjYtnM38HTjdv4LRCKNvgg06q/EZiM55CPmFJsYOd1Ia/ZNdwQ9+ObBOUgGEvuuoJ
         dJlH/4lZ4rKekdeHA9X6DN1JSueuybLpY8F2gnUN78HIMkr4sKoPr/hEkUToKdAh8B48
         0QmQ==
X-Forwarded-Encrypted: i=1; AL+hErGpXxXvWHT+xhIAVj3HEkXpVWVy732UhiekgSo3Qoyi8lKIh3wqu8r0lFc8gUCnXStmq6TddyW1KF+N@vger.kernel.org
X-Gm-Message-State: AB4q+uEwY8JKcauKt7VdkwwXFogu/G+hWPgAYhLsNAvIbnuoYElJLiiM
	8piQcsY+KFoh3sK4RALsTU3JDEP24lWbtDvb3hmbktgjdq+GCpGoiF/o
X-Gm-Gg: AZFdTZetSpM0ZnUvRpaQyXdMvN4qnNa45qGt1p/Ri/QGZ2IzD0gohFNOBfbTSnVNcNt
	cf9klL37XTDmiFaQqsvw92JWtIiKjPXf6KHj1oaBTBBpSHsFaK60fZgj/NdKWG7NtQSKZmiJ7qj
	ZGchwb7xm+MtM8gKKqAgapPkjlKbrFBA64rWSkhUVdHCXUzHkM+JR7B660fTJ4RYP9LgSyDlwqb
	UfLof+yOkWN7Isw/pqfj55K1qntkhRY8MemqZ1+MUMkTyg+FZ3yianYFWZCgzx+HhKZIWliLI/V
	aYiOnayur6WLaJmOli55NZJiCOSIF6hHM5ogtUGGNKCvPl+0YCQEIt/QcQ5Wg5Y6+/h5iLYwujO
	Mt6hxxCXA/LRg4BVfxUeMyF7dbklGAvfkPzBwX6lcouiWqRzyajglJj+lGyMFVnp0N+1+cB5pJi
	7ADqodu37N/OvQiHJ89HfKLG1vvBFCzsmkmU4P3GeTmjbdZrNDCO2Ax5KMlIkvxcZSKojSIsU9x
	Sh4rfmsAQwJ+YPrjz4ima44Wsk8JzynH8z/IQR6DtbJ+bPUiAonTU3dYrTnCReUg+4YWsoKLjOO
	VNH+uER/7c2jpYVh67jfui3N24SkOSmRZTrdfHD8fJnK5XGHukUV
X-Received: by 2002:a17:90b:1847:b0:3b5:d94a:fdeb with SMTP id 98e67ed59e1d1-3bbbaeb5620mr13039014a91.6.1798392186017;
        Sun, 27 Dec 2026 09:23:06 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb971ad0c3sm16252027a91.1.2026.12.27.09.23.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:23:05 -0800 (PST)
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
Subject: [PATCH net 1/2] sctp: start shutdown on restart in SHUTDOWN-RECEIVED if closed
Date: Sun, 27 Dec 2026 17:22:52 +0000
Message-ID: <20261227172253.4105668-2-w453y.me@gmail.com>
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

Start the shutdown in this state too. The state of the socket cannot be
used here: the peer's SHUTDOWN moves it to CLOSING, even if it has not
been closed. Check sk_shutdown instead.

Fixes: bdf6fa52f01b ("sctp: handle association restarts when the socket is closed.")
Cc: stable@vger.kernel.org
Signed-off-by: Abdul Wasey <w453y.me@gmail.com>
---
 net/sctp/sm_statefuns.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
index a8ec7f975..5b60c96a8 100644
--- a/net/sctp/sm_statefuns.c
+++ b/net/sctp/sm_statefuns.c
@@ -1984,13 +1984,16 @@ static enum sctp_disposition sctp_sf_do_dupcook_a(
 		goto nomem_ev;
 
 	sctp_add_cmd_sf(commands, SCTP_CMD_EVENT_ULP, SCTP_ULPEVENT(ev));
-	if ((sctp_state(asoc, SHUTDOWN_PENDING) ||
-	     sctp_state(asoc, SHUTDOWN_SENT)) &&
-	    (sctp_sstate(asoc->base.sk, CLOSING) ||
-	     sock_flag(asoc->base.sk, SOCK_DEAD))) {
+	if (((sctp_state(asoc, SHUTDOWN_PENDING) ||
+	      sctp_state(asoc, SHUTDOWN_SENT)) &&
+	     (sctp_sstate(asoc->base.sk, CLOSING) ||
+	      sock_flag(asoc->base.sk, SOCK_DEAD))) ||
+	    (sctp_state(asoc, SHUTDOWN_RECEIVED) &&
+	     (asoc->base.sk->sk_shutdown & SEND_SHUTDOWN))) {
 		/* If the socket has been closed by user, don't
 		 * transition to ESTABLISHED. Instead trigger SHUTDOWN
-		 * bundled with COOKIE_ACK.
+		 * bundled with COOKIE_ACK. In SHUTDOWN_RECEIVED state,
+		 * CLOSING can be the peer's doing: check sk_shutdown.
 		 */
 		sctp_add_cmd_sf(commands, SCTP_CMD_REPLY, SCTP_CHUNK(repl));
 		return sctp_sf_do_9_2_start_shutdown(net, ep, asoc,
-- 
2.53.0

