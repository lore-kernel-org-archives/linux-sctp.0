Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900723;
	b=4hPu2nTbWvyPn9UAAd0myP84nJZfhQnMd2RTnQZlwFUY1XbWBaXp/WN+4WlqtD5p2Bll
	 /wOZ33ZkgSFkg3xx5e3VjLFM2nsJHC7/+bGc4TnQD7LolMfKtKmO/MZrlRaFIflDiOYHF
	 NNf1odbGOdODd41997D3DYojk9bZsnO9XJsZhUGHTGYmxPUGwJ+m1+oouK1+dT8d1axUC
	 NCBkFnZUfDv47Id50wv5nTjFtFZb9S2d38188oFkaJezdXiTbbNfRb9CpWuCPheaX82dZ
	 lX8k5uQTdLzKTs1LBqaOVOpjSrXEcnshnNOEaNipxxotUvFo8Zn7mmJzvH3mFVJEWRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=a+0fkTUUQ5kz9WOJPVJ6MovXnAPAu7o9JdBARoJcMtw=;
	b=jsFODALcg0k5Z0OBDDyVA/yUl/xZc0FanY/JazpSgGedrI4VRwsFyxcdvqqBezNBenyI
	 dqDbVDxlmCdVazCVWdvQb6tTsHfjAQywUM4mMJo1aQ3pKlFMK+B+MKO+VJnLqWn7tzu5x
	 fjWNH5xalGMMY6d/nWGAlD+n9qLEHZ4CtRPML/059TSOjxUr6YdW9nB1ZKuHqz8cjMlvx
	 Gm7PwwWJ63lHDD1ZG1wXINVlaGoRrq+b5QNQr0w27QP+C3By2QR/W4ypsHDJhwfeq3p+2
	 8ek420mZV+jz4OMdSq4LZfT9CKGUAXlOTOlyrSH98t2HP0VAvbL7W0nDtCSQPcD/zHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LTITSsa7;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 986B0606A684
	for <linux-sctp@vger.kernel.org>; Sat,  2 Jan 2027 14:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 986B0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LTITSsa7
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-92489d5040fso80408216d6.0
        for <linux-sctp@vger.kernel.org>; Sat, 02 Jan 2027 06:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798900721; x=1799505521; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=a+0fkTUUQ5kz9WOJPVJ6MovXnAPAu7o9JdBARoJcMtw=;
        b=LTITSsa74DFz8c+0jfZAJJaNlWVeSOGxHxYKBsSOHR2fHNyCKOzD8gZ0MmAl9VQ5K2
         JlpUkLOAJX42gJkCWHU1dCi2XMGV5M3npSYjfLYrOhcsvMynl18ZxFF52R0APNoMbUKA
         7iMGZoL52nv9GgI8ymf0IXoy4rO9RyWFk1J8Sldn3GgZbf0kjrb1gnW+bxxqDDvZZzcC
         QyTl3/hvlR2fPAYdQ3Gu0UAkX4v3q9IauxBNiNVelfY9COR3YGLPL9ogfvt3g2/kmaLY
         9aO+Kki2UaFHwRBHg4WVfx24RMB5I2gIu2wf1c/VaT4BYk2JnLviTZsNmnDEqP0zrknZ
         r9pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798900721; x=1799505521;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=a+0fkTUUQ5kz9WOJPVJ6MovXnAPAu7o9JdBARoJcMtw=;
        b=ijoPDVtPyVZrZdq7r9ObJGSSqF6PGD/uFiHi46MGHcxvnrG9WIA9dozF7ctkSNxrSV
         6Rx2wFBw/hCMHB+UkDhlhNjId9A9CA2xb6pzBDhOjoeE1gc/u1qWUwWsknDEpwl3p9ht
         /YXXde10XOuqtq4aLtqJ7FgB/jIDmOZ5i0atbjcqaH2dLq3tGYE8Xo7nqYWeakMJjxnQ
         GuAMo984mvMAZ9FSvqcQFWn14Y7Fepqcf7HSEEr+BUhCqh8sfjnRCuxG0K3WYjZXjD+z
         g/L1oZvdi9pLuubdjND5OxieeJ7xkExc8MapZjQ0UdlJsH4ObzTpG6P5OxagNiupErph
         FL4w==
X-Forwarded-Encrypted: i=1; AL+hErGnEP+CXmXFO05oVRlrKBhtNrX/fwgtpuhokpdsscq9HZArMWWhV9nbN5tHEeNg7ISNLqRYRgy6rHmy@vger.kernel.org
X-Gm-Message-State: AB4q+uG6tSL3gi3PHbMskL0Zu0Pfjks6OEM5HJ55tKwyr5kTtsHdzaU6
	HdTBiQAamL+oUelDALshyQCGTiNkJ/14SBlt/hTTx9z/5xBOezQOqLqc
X-Gm-Gg: AZFdTZcSZqFE+GAH78nDT59NOC4kBxvn+8nJaSqRfj9z+e1b2/NEZvDBtUKmrU7LkIX
	jMfUw5eqmjntiUWyospkgK7E4tpukC7xyO1ReBtqAx+V3P1nMviO4Cr9aPEUhPfb7QL1NEQCaPE
	rrNTRJiFiyO0Cy4bRn8iIeUecoxXywFipfTgSVW3oe+5L1gstXVJ+Pq8oo7L8Uwz+3YDtfBP8Yt
	NdPRiUw+z0plmpnm77lX8pteRURYLc0NkB+5GguPBnWEZCE4yvQc5K6yaP6HjN49Gz/28hgpIxq
	xDN2iIPbDenMM0Kdfc3BEMsqOgS1hHqjf0bUM0yL8PXiXFtL1wJGJeY2NAw0vAZapz8CIa9ChGj
	Eze0m67aNY5TvPdP20wyzxA14AK981+6ytsNfUd2uT5HlH+k0/TaSqv+HnAlipo1ItWVxpALB8N
	uL8hjDluifSw+TGGgNl/EjB+5bW2BBqABgQUnswo9N5xQgQil7iSMMiyyK6tJvN+6LoUZ44+OcG
	Jawmm30LN6f+Dsum0eVFloqg3Xb80DHCJtkeCB3ylc5x1p6I5pb2W9so+CrkOAjlE27TUJjyqIf
	F75EBTzgefGbkav5zHG9yTx7cykSGNiPBFIyu+3i2yuiXRc5ps5tXg==
X-Received: by 2002:ad4:5cce:0:b0:925:c0b3:48dc with SMTP id 6a1803df08f44-925c0b34e22mr662022596d6.41.1798900721610;
        Sat, 02 Jan 2027 06:38:41 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249eee1920sm296570476d6.1.2027.01.02.06.38.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:38:41 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Sat, 02 Jan 2027 09:38:32 -0500
Subject: [PATCH net] sctp: do not make an association AUTH capable without
 its own HMAC list
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-sctp_auth_late_enable_20270101-v1-1-d6de3b19065c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2NUQrCMBBEr1L222BSiFKvIhI2cWMiNZbsVoTSu
 5sq+PlmhjcLMNVMDKdugUqvzPlZGphdByFhuZHK18bQ6/6ojTaKg0wOZ0luRCFHBf1I7l8fokV
 tBzuEaKFJpkoxv78HZygkcPmFPPs7BdnU28wjk/IVS0hb1Ib7B7JQhXX9AAoFY2qkAAAA
X-Change-ID: 20270101-sctp_auth_late_enable_20270101-6f5a05959cf5
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, 
 Xin Long <lucien.xin@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, linux-sctp@vger.kernel.org, 
 netdev@vger.kernel.org, stable@vger.kernel.org, 
 Nicholas Dudar <main.kalliope@gmail.com>
X-Mailer: b4 0.16.0

An association copies the endpoint's HMAC list when it is created, and
an endpoint that never had AUTH enabled has none. SCTP_AUTH_SUPPORTED
can enable AUTH on the endpoint later, and sctp_process_ext_param()
marks the peer AUTH capable from the endpoint's flag alone. An
association created before the option was set is then AUTH capable with
an empty list. sctp_auth_asoc_verify_hmac_id() takes the number of
entries from a parameter length of zero and searches past the
association, and sctp_sf_authenticate() can then compute a digest into
an AUTH chunk that has no room for one.

Cookie authentication does not prevent this. The connecting side
processes the INIT ACK without unpacking a cookie. On the listening
side, the cookie is authentic and holds the empty list from before the
option was set.

Set peer.auth_capable only when the association has an HMAC list of its
own. With addip_noauth at 0, a handshake that also negotiates ASCONF for
such an association now fails, as it already does when AUTH is not
enabled at all.

Found with an AI coding assistant. Reproduced on an unmodified kernel as
a KASAN slab-out-of-bounds read in sctp_auth_asoc_verify_hmac_id() and,
without KASAN, a panic in skb_release_data(). With the patch the same
packets are discarded and the log stays clean. A listener that enables
the option between INIT and COOKIE ECHO no longer gets an AUTH capable
association, AUTH enabled before connect() works as before, and the
SCTP selftests pass on a normal and a debug kernel.

Claude Mythos 5.2 assisted with this patch.

Fixes: 56dd525abd56 ("sctp: add SCTP_AUTH_SUPPORTED sockopt")
Cc: stable@vger.kernel.org
Signed-off-by: Nicholas Dudar <main.kalliope@gmail.com>
---
A report with a reproducer follows to the maintainers only.
---
 net/sctp/sm_make_chunk.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/sctp/sm_make_chunk.c b/net/sctp/sm_make_chunk.c
index cf5b5d390ac4..078bfa387b13 100644
--- a/net/sctp/sm_make_chunk.c
+++ b/net/sctp/sm_make_chunk.c
@@ -2052,6 +2052,7 @@ static void sctp_process_ext_param(struct sctp_association *asoc,
 				   union sctp_params param)
 {
 	__u16 num_ext = ntohs(param.p->length) - sizeof(struct sctp_paramhdr);
+	struct sctp_paramhdr *auth_hmacs;
 	int i;
 
 	for (i = 0; i < num_ext; i++) {
@@ -2067,8 +2068,14 @@ static void sctp_process_ext_param(struct sctp_association *asoc,
 		case SCTP_CID_AUTH:
 			/* if the peer reports AUTH, assume that he
 			 * supports AUTH.
+			 *
+			 * ep->auth_enable can be set after this asoc, or the
+			 * cookie it is rebuilt from, was created without the
+			 * AUTH parameters.  Without an HMAC list of its own
+			 * the asoc cannot check an AUTH chunk.
 			 */
-			if (asoc->ep->auth_enable)
+			auth_hmacs = (struct sctp_paramhdr *)asoc->c.auth_hmacs;
+			if (asoc->ep->auth_enable && auth_hmacs->length)
 				asoc->peer.auth_capable = 1;
 			break;
 		case SCTP_CID_ASCONF:

---
base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
change-id: 20270101-sctp_auth_late_enable_20270101-6f5a05959cf5

Best regards,
--  
Nicholas Dudar <main.kalliope@gmail.com>

