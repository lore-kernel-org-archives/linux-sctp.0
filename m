Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797989046;
	b=aGYfSMi4matO3Wntgk8jdT8TQ6VSsOC6RJv/PIRv1TFQ99lMImeZjcqMJISfih7Z2Hac
	 IiDsdLlDjroK6Kp6LM0C38bxK7eU7QgchPAfZKc65g7bRBkxwu8WVtAtuMtFAv78aM8J6
	 LbeKpcGPALgFgRQ4TNfwwT3jTQOl4uPJuX2//bzBpCjzgyqw0hbIkDaHezJ+h6UWol1jb
	 2iEVC9DhujHohFrtL3eKaGORAPdOIiNLU9fJXSfa9kg6yc22KeeRHrBvxZ0FRXM2BSq3q
	 a3618z6ee9LKs4yBNCCGDLacilX4zg5H3grWuzCBADzf1CqKCng2wHZ62lQuwtMfl8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=uuXHcs9xecesG8qjN8nL4uRi+OHBXCA+12s11S3lcXo=;
	b=Gsfn2CHQOL5utmPttO261eY2XIPZD7OalOe6yUAGo4evWss6KtPG2A7aGiI4Hhb1Hdc/
	 6SavpKy/E/NAykOif3WFGXlfHnBdJwrxyUzLbJEFdhuIh+I6AMdGSgqbnsuDaZDNrGOLp
	 rS24qmFpAIh8n3kbUXH+UbQUglJNKmDJNFxi3mvuFDiQDDn+X5j/sjCJJK4RbvRDfWWoC
	 ZKRwn9V1ByrAU/Qy2gYQjW4VGso2gpiFeVsbBjT6gv4I1myYyU+tlkfpilXMfnVuvf+AD
	 nXUNKCnvkkA4nNo9Uq8Z1yj/rrHccHbD6EjIZFv9XyUOBIzetw/HWl6jmVvHvQ2KYVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l3o+tWGV;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B23E9606A333
	for <linux-sctp@vger.kernel.org>; Wed, 23 Dec 2026 01:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B23E9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l3o+tWGV
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4fb73e868aaso1416226b6e.0
        for <linux-sctp@vger.kernel.org>; Tue, 22 Dec 2026 17:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797989045; x=1798593845; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uuXHcs9xecesG8qjN8nL4uRi+OHBXCA+12s11S3lcXo=;
        b=l3o+tWGV6JbnROP6CdGqDE2slHezjCo/ys0Kc71amJc8Mbyg7Vm4kqqxDXMitGz4+n
         HVyRKHRUBvLegnIt1fqSemRXoRQwW2gC5isM9iF951vXjLjpJIjKIpp/P6oSCGm3m2co
         HKSOfqMh0pP1ZmjQ2YY14weGRSm6fUHkCkQlg8Ht5EnWcnJ3us6/G3c/2kE/l3g/sH8N
         lGV7GMSmn6wHwjtVmBG3WhXCc8t7CzTAcErryoTJEbQe/0vcAvg+QbasibLkPvyLGKp6
         n+0OGQpb6H4atDnVYovPDee7PELV+NlG4sBVnF9563yTTGrMNjr/r0LSaw18JsMnOB4q
         03Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797989045; x=1798593845;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uuXHcs9xecesG8qjN8nL4uRi+OHBXCA+12s11S3lcXo=;
        b=V4uGQM89jNXsgD+xpn+vrSp5Kxr44z5ZGW0ssralipauL1cb9+a/Muc/cT+Lk+UvIO
         I+imBDXpEQgc/7TUwscOXbW2FIBDwGc/h2vLrqfNgrbBdqYU7BxTRH1YY1C8uUB64GCz
         zk54EHGn6VZ6/SrI/GzSTeUvmODeTYt5JgOpHkYrcBwDzvdZtP1Wj+9se5a+qLixpyqk
         pPVcprZMvKgBlBqbf59XqLqa48nQ1QD+l9gsHJt7uFkjpRpVD+2K1fy0O7xBos2e60F1
         LU4Zo7Qqf8vjJ71a8yI8/zQUH1h/Oq8NmVqLqsqp1sD2ahwq9MUazPDUrWK4TSj2e5MZ
         S7hw==
X-Gm-Message-State: AB4q+uF9Hgzz9xwYoTVkOl3yDIK020jnSFE0GtPbH6WeTi0kffryL3O9
	ZHLSN28KR9Il8e2VRie+YuOZHQXb08CQYsDgNSO1hbYHgHVWHm0ntxEWYCR3uowjO+qJZfbLvJo
	0j0ylQbB4w9WnBO/lFG7/6zp2Ar6C3fTNq4xBAAq2zTzdUdWed05MnH9pzyW+xI6IEWgEJ6tTMW
	PaNPhCW/K9qfjjtrum5hdUuOkGhfOJ+Bj/uyFH14FqmUsMm1n9Hw0Gs2FmZAjGLf/XvsovIzLGV
	w==
X-Received: from iowa11.prod.google.com ([2002:a05:6602:148b:b0:9ee:3fdf:1dc])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:5195:b0:573:f2e:2c17 with SMTP id 5614622812f47-589a376b30fmr3466981b6e.45.1797989044463;
 Tue, 22 Dec 2026 17:24:04 -0800 (PST)
Date: Wed, 23 Dec 2026 01:24:03 +0000
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223012403.3843534-1-zhenwenliang@google.com>
Subject: [PATCH net] sctp: wake all asoc waiters when the association is freed
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-sctp@vger.kernel.org, netdev@vger.kernel.org
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Xin Long <lucien.xin@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Senders blocked in sctp_wait_for_sndbuf() sleep exclusively on
asoc->wait. When the peer aborts, sctp_cmd_new_state() wakes only one of
them, and sctp_association_free() then removes the asoc from ep->asocs,
so the write space wakeups from sctp_wfree() no longer reach it. The
other senders sleep until a signal arrives.

Wake all waiters in sctp_association_free(), once base.dead is set.

Reproduced on next-20261217 as an unprivileged user: two threads send on
one association until the send buffer is full, then the peer aborts. One
send() returns -ESRCH and the other stays blocked (9 of 9 runs). With
this patch both return (0 of 9).

This problem was found with AI-assisted search for siblings of recent
fixes; I have reviewed the analysis and the patch.

Fixes: 52c35befb69b ("net: sctp: wake up all assocs if sndbuf policy is per socket")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
sctp_wait_for_connect() sleeps on the same queue and gets the same
wakeup; the reproducer only exercises sctp_wait_for_sndbuf().

 net/sctp/associola.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/sctp/associola.c b/net/sctp/associola.c
--- a/net/sctp/associola.c
+++ b/net/sctp/associola.c
@@ -336,6 +336,13 @@ void sctp_association_free(struct sctp_association *asoc)
 	 */
 	asoc->base.dead = true;
 
+	/* Waiters in sctp_wait_for_sndbuf() and sctp_wait_for_connect()
+	 * sleep exclusively on asoc->wait.  The asoc is no longer on
+	 * ep->asocs, so sctp_write_space() will never reach them: wake
+	 * them all so they see base.dead.
+	 */
+	wake_up_interruptible_all(&asoc->wait);
+
 	/* Dispose of any data lying around in the outqueue. */
 	sctp_outq_free(&asoc->outqueue);
 
