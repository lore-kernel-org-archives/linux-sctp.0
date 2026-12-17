Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470024;
	b=f4eBbrOsZYib71fqHJV1Sg6yMlYIvBhvS0EMD++cH5R+jCvSaG+UF1Svt3nuAtVi9fS2
	 s6lOc/KbzdGuOzCLBORnbeD82j9mOVLBfE2FZfi20n2lGmfebP3jbODEAAvcoqBKfSJzq
	 nR/FQinVDWOk0jIjtxjoD0E66WYr3cUFacUlodl78eLogoZ1oZ1uM7Zs4XDsJhD1FS4pK
	 hpu1XDLjKxKGlOptVILq0TxgKepJinRv+pkdfDtUOXNAkH6NkZsy+9JSVkTE6MUiDMIMt
	 LBz7k/aINc1Q7stsbs1sRllthBwnpRYTxwzNeLwcprss46u87fjVj16QNYZzr3v6IkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ufOKnyGRVCieYYiqqzZWpu0/MFo9OWohbAXs/TimXfw=;
	b=Ap7vRbp21R65w9RXQpDgE6PP6r5pwHZKJYXKN8U80IpEmE/gLxVJamVjaQ3xrnVKZT/Z
	 eI6BqqVX4BKvj4ZNfiWNiAMfMHYMN8q1nuOqZSUgFiUdSek/fLmlFSSDsSTslNWah+x/0
	 foc2Dgu/4JQ6+jaIrzDrr3cBMUJi5dd640kcqrbgJMQzBHkS68/L4XWzuDOIQIwkNbzBd
	 cH/g+mGx0egErQW2AqmtQw0F6lNfsRdqyBgz3QcB9yZCXo9XaDkUDulAOn+0xNonn7w4G
	 73nvURggNyb2ccmMJbDXPB4Bw8QS495reC4cdK/Bv4rOCAkxzZFGDGX2OUg03s8UpqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ67ppfB;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81863606A31D
	for <linux-sctp@vger.kernel.org>; Thu, 17 Dec 2026 01:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81863606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ67ppfB
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f402a8ae66so291895ad.2
        for <linux-sctp@vger.kernel.org>; Wed, 16 Dec 2026 17:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797470024; x=1798074824; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ufOKnyGRVCieYYiqqzZWpu0/MFo9OWohbAXs/TimXfw=;
        b=FZ67ppfBBXsk9GOD+OzenV96m5qgeWDuufYMSsaVubM2oJKspnN2JasLegfGlqYVhw
         MOgTzhR1CJD1xHhHllwkfTeelt1coCVEUB2PNh9mwHvWC1+u7gP7qhzEKr1gACs6ZOvv
         2BWxI5YxE0f94ahW4pjaVjW1E/cd8xOv0ymhRl1dI+S/0z7UC6x+f7YASrsd7larOXfd
         fsKtlgtLEckfVt3BRSZlpyItYFTNkWp82mQ2fWWls/Pek960xp0gjPHWFhssMUt8TfDc
         PuhfoTP9+dYxDskjigATk7lEjmzRhNL/GhKdiW//4LMQsJcuCyWj58sopxt5PvuqyGRV
         cOZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470024; x=1798074824;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ufOKnyGRVCieYYiqqzZWpu0/MFo9OWohbAXs/TimXfw=;
        b=AxzsFJT/huvp5+8ui1PRvDpu9ZybGqR5E37zkxv3p6b6JaaiIloKV2r9y/V2hPsB8L
         Rc2xpXANQuvUVgqmJIrxujrd9z0ll4PvP29iaYa5rS8Kq5hKccilQh0QHRmvvlaOVn/k
         2iasOtDoti3AYDW2moQL6Ni32nkZrMBqhOg+y25XSFxk6oHC0WJR3B+fLnM8Xij2o0GB
         hh/K7BHYXITO2J7DQUuuRIA6Z6wmr3na+M+VQrkoNGsrn/BIzHsu99r2VSQYuNMzIHcR
         q0oHir3J4ozXe07Eq6ZUAUjm/cxbN4momeysCZHWjq69nKzhZUZQtS07qn2B5Q377g5r
         E8Vw==
X-Gm-Message-State: AB4q+uEOwN/Q7gbyvlq+PZyrsnVlbQJ0WhP5Fp+wfUmDc7Mfa8Z5W/c+
	S+LefikWp58lAS9LeoKeqF0wFozFLBye898MKLq5glOPrIk4zf9XGew6
X-Gm-Gg: AZFdTZd2UKTZeLEfB8N3cyCHYm7aJHyU35L4dF5a6Xq/8/eoujl4NNTBpPjRo/mHYwf
	K3nFXNBHzxZtI+4MQg3QHxG32iF7cfc3kOnyf6xbF9e8r24mk6GCasTwYJK1xGwEoUBMWy+eZks
	PtCyBvTWm/WeuU1A9AfzV8vGs6Ue9H1M53XkK53gTIrqSVFX6kQvIOkhxA6mzRS21KBo1Pic1wT
	gwT1ElWvzJ+c+XkHDaSvxqUyx6YB2ybFqcMBdESE7wx1Ipnq1Fe66pkJKZf8+QwCaNTDqJSOZgj
	658p8biSNKyYTOFR1JZmGlzGuM3McrGufLixb2uBVJMeVUKQU2vP7C6bLoc8mQtcX+GrjhwFVYF
	sud52vKBDXbOw3h+rUaoTIvYK04x3k8ggKskZGXUWQLyY0a7RbwtCyc8nuHQRbqWSh5HDVxq1Ph
	kTe9g5EB5dcVPxZVoESNT3Il46aowaoaCeMBAU+FnyUXc1RPDgNvxRlVVYsiD+ZjN//5uycSTmW
	6zvSEPo4e4gcZp49fZv+4F7emc9TgkaQxVfX68pXRZsKUoZFnt7ajKlqedHwIfxcOl83/26sUzR
	1C3qeZUTYfcDgmpmDtM3bNr5nIyVEdkkTsXsNrFWmrblC9Lf13IpR572UgiSSjspJEu9qoRlytr
	Vrr/LgF2G6jUGiFWaHkDSIXDwDM15PcqX5TRxO0DNhLtPlja9KiQMr+i2
X-Received: by 2002:a17:90b:52cf:b0:3b8:adae:e1d2 with SMTP id 98e67ed59e1d1-3b970165039mr87647a91.4.1797470023891;
        Wed, 16 Dec 2026 17:13:43 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm15402698a91.9.2026.12.16.17.13.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:13:43 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net] sctp: ignore a late T1-cookie timer in COOKIE_WAIT
Date: Thu, 17 Dec 2026 10:13:28 +0900
Message-ID: <20261217011328.103012-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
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

A Stale Cookie ERROR received in COOKIE_ECHOED makes
sctp_sf_do_5_2_6_stale() stop the T1-cookie timer and move the
association back to COOKIE_WAIT. The timer is stopped with
timer_delete(), which does not wait for a callback that is already
running. If the timer has expired on another CPU and
sctp_generate_timeout_event() is waiting for the socket lock held by
the receive path, it gets the lock after the state change and runs the
state machine with SCTP_EVENT_TIMEOUT_T1_COOKIE in COOKIE_WAIT. The
state table has sctp_sf_bug() for that pair, so sctp_do_sm() calls
BUG() in timer softirq context:

  sctp: bug in state 1, event_type 2, event_id 1
  kernel BUG at net/sctp/sm_sideeffect.c:1260!

Apart from the unused TIMEOUT_NONE row, this is the only sctp_sf_bug()
entry left in the timeout table. A late T1-cookie timer is already
ignored in CLOSED and in every state after COOKIE_ECHOED, and a late
T1-init timer is ignored in COOKIE_ECHOED. Ignore a late T1-cookie
timer in COOKIE_WAIT as well.

This was found with the help of an AI coding assistant. I reproduced
the BUG() on unmodified x86_64 kernels in QEMU, with a reproducer that
I can share privately. With this patch applied the reproducer no
longer triggers it.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
 net/sctp/sm_statetable.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/sctp/sm_statetable.c b/net/sctp/sm_statetable.c
index 1816a4410..618b46274 100644
--- a/net/sctp/sm_statetable.c
+++ b/net/sctp/sm_statetable.c
@@ -781,7 +781,7 @@ other_event_table[SCTP_NUM_OTHER_TYPES][SCTP_STATE_NUM_STATES] = {
 	/* SCTP_STATE_CLOSED */ \
 	TYPE_SCTP_FUNC(sctp_sf_timer_ignore), \
 	/* SCTP_STATE_COOKIE_WAIT */ \
-	TYPE_SCTP_FUNC(sctp_sf_bug), \
+	TYPE_SCTP_FUNC(sctp_sf_timer_ignore), \
 	/* SCTP_STATE_COOKIE_ECHOED */ \
 	TYPE_SCTP_FUNC(sctp_sf_t1_cookie_timer_expire), \
 	/* SCTP_STATE_ESTABLISHED */ \
-- 
2.47.3

