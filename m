Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.188.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171597;
	b=LgKYKaNM1Dguj2dzlxF+Hqca9AsTZILbaZBqJZfDg5UzgKbTGANsCf0cZ5sNt6nSzx9P
	 ioR74zP3Phycoq3PLXnpkUhgjcZodybo449iIvMZUWJEhh8Yk7vuqqqxBpxYExjSuTAF2
	 WbloQQ360mD4dfZGEZ4caoMcg7tu2YSHKRpM688oYGz2B6Vzy58MroGRsnvXJ/rJA1Re7
	 OYFWq1rLbhM3WUXziQXIU6ZuSHxfHhR0vdJfL6/TLmFsqTlUy0Hd2EhfEoWGC4GLnueUc
	 5eCQHX7Xi5q5sI9V9kixm5ZAROzOSlDc1iOsDjtbGaQYW0R8LAmPEJienSPWi0VoHcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171597;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=x5t7Wj5BXaWvVYQF6CZyyLATolIPOYbzsjXotaU/1iY=;
	b=aiQNIU5k5k0sTFJSzWms8lF9iXg1BaJeUsqb1RAFRX2Tys7a2wepC2LkMm7Kp9chunov
	 v08jY6+N0HzXprExDK+u70jskrqXz012epy0Zrp7efGTxAtumiJD5utRfVxJLYUObw+4F
	 K0jA6VMQ5oZ1xuTYTcYoPffxKP74y70v2fZHwmfaJoyq8PbdNpbDBfcXOBfDgow74pnGj
	 MGIMwIRKwoPCjrbfszRH7WMiZTIS4njSnSBw+7nbX6tG49cV2Mw3oinB9j5bEDgeeKnJs
	 GZY7CZd6Hop9qDdZ19ev3c7noxw+RJ095mLIomJJlxo4QHpbtuSGfgim6yrVXtjhW6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cyber.gouv.fr;
	spf=pass smtp.mailfrom=oss.cyber.gouv.fr;
	dkim=pass header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=CdVGTmYJ;
	arc=none smtp.remote-ip=51.159.188.251
Received: from oss.cyber.gouv.fr (oss.cyber.gouv.fr [51.159.188.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3265C606A31D;
	Sun, 13 Dec 2026 14:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3265C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=CdVGTmYJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=oss.cyber.gouv.fr; s=default; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Sender:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References;
	bh=x5t7Wj5BXaWvVYQF6CZyyLATolIPOYbzsjXotaU/1iY=; b=CdVGTmYJuuIeAnBKFBdNdshky7
	gEUDRE29ZLZCXGNxqOyzEmzw+aiO4CHXRASA9CyZgScmBOudPSAkOi5cx5zSUr9vi3S5svvpQ2bXc
	gM+hscxAcyxfTHWiH9UD5klnKO2FhZ8JtpDRwqfmc+dHDOINB2aXI1wDCKvJQVl4GB/l42FnxZsIC
	iUyj2vk+UwVzJx+oUynwpc3b0EfjcKTU+aOu6e1K8c+vW59KhHUESFF7bsSXsEg4E+QjvNJJnutSu
	2B8X7AU77gdA64d/Kxqc+Kqw1Iv76utqqePUlB1kOjdDlZ3Lozx+azLuwGcV8gwmeHgYSdWAcEmlO
	iw9wgveQ==;
Received: from [151.115.150.205] (port=58038 helo=gepetto..)
	by pf-012.whm.fr-par.scw.cloud with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <Jeremy.Jean@oss.cyber.gouv.fr>)
	id 1xckQd-00000002uWX-23XP;
	Sun, 13 Dec 2026 15:19:55 +0100
From: =?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>,
	stable@vger.kernel.org
Subject: [PATCH net] sctp: auth: discard packet after delayed AUTH failure
Date: Sun, 13 Dec 2026 14:19:16 +0000
Message-ID: <20261213141916.3880967-2-Jeremy.Jean@oss.cyber.gouv.fr>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - pf-012.whm.fr-par.scw.cloud
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - oss.cyber.gouv.fr
X-Get-Message-Sender-Via: pf-012.whm.fr-par.scw.cloud: authenticated_id: jeremy.jean@oss.cyber.gouv.fr
X-Authenticated-Sender: pf-012.whm.fr-par.scw.cloud: jeremy.jean@oss.cyber.gouv.fr
X-Source: 
X-Source-Args: 
X-Source-Dir: 

When AUTH precedes a duplicate COOKIE ECHO, sctp_assoc_bh_rcv() marks
the packet authenticated before checking the HMAC. If verification
fails, only COOKIE ECHO is discarded and protected chunks that follow
are accepted. A remote peer can therefore inject protected DATA and
control chunks without the shared key.

Use the endpoint AUTH setting for the delayed check. If the check
fails, call sctp_sf_pdiscard() to drop the rest of the packet.

Fixes: 59d8d4434f42 ("sctp: delay the authentication for the duplicated cookie-echo chunk")
Cc: stable@vger.kernel.org
Signed-off-by: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
---
 net/sctp/sm_statefuns.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
index 6a4205d..1d992be 100644
--- a/net/sctp/sm_statefuns.c
+++ b/net/sctp/sm_statefuns.c
@@ -653,7 +653,7 @@ static bool sctp_auth_chunk_verify(struct net *net, struct sctp_chunk *chunk,
 	 */
 
 	/* Make sure that we and the peer are AUTH capable */
-	if (!net->sctp.auth_enable || !asoc->peer.auth_capable)
+	if (!asoc->ep->auth_enable || !asoc->peer.auth_capable)
 		return false;
 
 	/* set-up our fake chunk so that we can process it */
@@ -1907,7 +1907,9 @@ static enum sctp_disposition sctp_sf_do_dupcook_a(
 		goto nomem;
 
 	if (!sctp_auth_chunk_verify(net, chunk, new_asoc))
-		return SCTP_DISPOSITION_DISCARD;
+		return sctp_sf_pdiscard(net, ep, asoc,
+					SCTP_ST_CHUNK(SCTP_CID_COOKIE_ECHO),
+					chunk, commands);
 
 	/* Make sure no new addresses are being added during the
 	 * restart.  Though this is a pretty complicated attack
@@ -2027,7 +2029,9 @@ static enum sctp_disposition sctp_sf_do_dupcook_b(
 		goto nomem;
 
 	if (!sctp_auth_chunk_verify(net, chunk, new_asoc))
-		return SCTP_DISPOSITION_DISCARD;
+		return sctp_sf_pdiscard(net, ep, asoc,
+					SCTP_ST_CHUNK(SCTP_CID_COOKIE_ECHO),
+					chunk, commands);
 
 	sctp_add_cmd_sf(commands, SCTP_CMD_NEW_STATE,
 			SCTP_STATE(SCTP_STATE_ESTABLISHED));
@@ -2130,7 +2134,9 @@ static enum sctp_disposition sctp_sf_do_dupcook_d(
 	 */
 
 	if (!sctp_auth_chunk_verify(net, chunk, asoc))
-		return SCTP_DISPOSITION_DISCARD;
+		return sctp_sf_pdiscard(net, ep, asoc,
+					SCTP_ST_CHUNK(SCTP_CID_COOKIE_ECHO),
+					chunk, commands);
 
 	/* Don't accidentally move back into established state. */
 	if (asoc->state < SCTP_STATE_ESTABLISHED) {
-- 
2.47.3

