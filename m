Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230212;
	b=4PCw9tHJHbV5rEnrjBF6HxKU+h+QESfpX6815ZEB18i1GHaiYhduUTaYGdyi9JwVpq9x
	 6olVpD39ofNILEBAVpD0rSbzndRCICqYDGfdfowHnrst84tG/8OJPYAGz1ppGOIkaIYEP
	 MNC/48bWbFKI/svW6Jcis06wyPUGSdIGmmsIy7Xccl1kNmTbxnb7i5DrcyJ/+wy05SPy2
	 vDr3muSBr8RzcEKjI86a37YG9BByjshBvF05vrhkYpHa2CaUqcUucKQ1Gi7vxNnHjQ5KB
	 dVqMSxGEcS48YbBLga+COEFx9qR0rZVX2xD8zOiNoJIT7UUFOGGM5EGkyF5N6qejRgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SQKLWMnWOGX8js5IQjQaVGlCmLu2T4gA+wrYJWN70dw=;
	b=A7e6b57ayIUHGdvbRaPj785mRwBL39T3+3AUCOm1SqaRbFAbOY3HMZNOpS8JQFHfQz4K
	 QVn0dDCYLcpKkc/w0Q+vmgoRwTFvIHpsTE7MyD/YJowQ/80rc9Ft1ObW6L8qbGO8TuiTJ
	 WByXoZwIw3jIy3QJLzt+1lDZVgQQtMRfduWfWaKD9d2PJ+os1xjaPCAhnPLimY8uUkp4X
	 RHyLz7gthbSpRQc+mxu7OImlXn34x95F6s5FuJz+kg1jf1gn4bU6GE8WQP9Ca3Gf/00Lq
	 lPAbO93bdilRpygMPKAHfvd2MUu5G5daJptGUY3NbC8WVwWiC4I6dVQra+vhpd+xPAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lpMSQaQE;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F45A606A69F
	for <linux-sctp@vger.kernel.org>; Wed,  2 Dec 2026 16:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F45A606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lpMSQaQE
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-92182125ec0so75993346d6.2
        for <linux-sctp@vger.kernel.org>; Wed, 02 Dec 2026 08:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796230211; x=1796835011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SQKLWMnWOGX8js5IQjQaVGlCmLu2T4gA+wrYJWN70dw=;
        b=lpMSQaQECMpf6KmpEZ0dTwKFqfW0qG7wJK5pjnYClz3MvEUWqF2x2L7eR9D/9FG6Ld
         XfL1oqbiywEb7DCby2oASBsmQb9gjy0dsg8sNooKeDK/PT11HWdlTxN6KaveG50F2oHl
         T1328AwepXy3g3zbUUMUJXdyqC/Ot8R7ktICEnF0qnX5v51irpW9+wNBJZQfz0EUpY8f
         sTUKX2XawnE3/Nmz6w4hMiMdz4HltVGjMAeKT3fiN85Q4Eu8ZcAdhBlksRxvGNVOK8xk
         YAwuHp5jPHzDVKA2ebVaU1FLyj/MXjZ+w2uNH9ulMvkm1oeYXeuQcKNlGYd4bsRjww0g
         NbgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230211; x=1796835011;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQKLWMnWOGX8js5IQjQaVGlCmLu2T4gA+wrYJWN70dw=;
        b=iICNorMJqsgyyjh6HSfSQGreWX/Fy8B/M0i99Msrxg/DoRQvkpmv+NspQzarl9z6tJ
         rFsyZWcDLuPgvJkvMpVfDNdpcr6TDJOMYzXOUkxauFNtg0pnXS7YgaccwuDy0YBhtRUE
         iKw+G7R657gcoWK+sgh/puTgolIpclcAx3z6/4EdeF7/9J+dwF6XEkaTAJ9iB4+sw209
         4Z0WW0uUojMobhkTaGcMJv5/gYfYNiSkynCsRN8UHJqad6OMQcihcauv4uBNx/6EJ6no
         DGzOOME+NFD2v2zAQb+YY2//aK59HfxxENA/p8s+mHLkE/9zBuHM3khePUKi88bA/Z8p
         sI8g==
X-Forwarded-Encrypted: i=1; AL+hErEp3WTMJsbFHsftmcvP99rttoxArvAbl3nw7NPrj75v5icDjbEJjmBUHkco/3KVX3jXkERrj08GFfyR@vger.kernel.org
X-Gm-Message-State: APuU4Z9enAVoXzSppmAnnrJbZd9/Vcyt3YhPwQzhtdgV4L2j3n9cr/vm
	TqBAZHYUk7LZNgTk3qhcq+fWm4Bqjv/1AWwpwp3E+sEDBwhluTf9PmQqiuyEvd1B9kM=
X-Gm-Gg: AZFdTZfV+UeZFiTnKRW+kLREXi9NwcZn/Y/Y8Dpwv+HdZQZxEcfAKztfYI+qevuvXHB
	INgeU+2y3vIswLXKN9oGdRtQM2lBFnyjfsAJ+WdrxLXf7lKl5hlkBF2O7ZeGxZ/nG+Prg6zfirK
	Ox1J4HOcCKgnIp7syvMIBTxy6T4Clvt8fC8Dii45mIe1j/QkoL5ScqVJ/VlPp21s3bia7RCRJQT
	BILmhQQit/oTxelUSyjpSRg0ERh0HgXSwp7qLkgmNsNQtb1tc0BxZotjMYPfGSMCn1yAjivHHDF
	kr8b8+153482dQ0DhxZCzofbS54/4bzX5VelRghWZLMapkRwZQdCik8+bRfWiChVuVa3ulan7TZ
	mpl7uMbCRkUPoE3xFk+X5u3To2wLWexZO+ibhlc8LdEvD/CQGOV+av4kmagcKBOtqekc97eAkof
	KTDgD1g7uI5iVJte9bvO5MOde/I7jyLYO60jjjChIJAieIqObcGYRrOVpLWoon2JjRRk66I0/HW
	OLKJtRjPPvUMPvw6Xl7NVPC/a8rb+PfsG4Uc9nalWhfLFF8al/Zm8mAk+LZQeqcCcL7P3E0F0Ce
	Lg6+cLhqTNrlhhGAAvSVp1QfRqmJU+27rKPOzKR3FFrZFiEWUZ2Gn/W2zlwA/BCqHVx6V+w6LaO
	1VZJOuzdrJGheEbwKYBlvbQ==
X-Received: by 2002:a05:6214:5091:b0:921:69ec:ebb1 with SMTP id 6a1803df08f44-92169ecec22mr563543226d6.12.1796230211639;
        Wed, 02 Dec 2026 08:50:11 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d14d1sm356327076d6.18.2026.12.02.08.50.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 08:50:11 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net] sctp: validate the Unrecognized Chunk cause length
Date: Wed,  2 Dec 2026 11:50:10 -0500
Message-ID: <20261202165010.50048-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

sctp_cmd_process_operr() reads the chunk type inside an Unrecognized
Chunk cause without checking the cause length. A 4-byte cause passes
sctp_walk_errors(), so the type byte is read from past the cause. In
the case run, it comes from an ASCONF chunk bundled after the 8-byte
ERROR chunk, and asconf_capable is cleared.

Check that the cause holds a chunk header before reading its type. A
short cause no longer disables ASCONF.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested only on net-next 19c484e12ed2 in arm64 QEMU with KASAN, with a
debug print added and an injected ERROR chunk: asconf_capable changed
from 1 to 0 without the fix and stayed 1 with it.
Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude Opus
5; the fix was drafted with OpenAI GPT-6 (Codex).
A reproducer is available on request.

 net/sctp/sm_sideeffect.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/sctp/sm_sideeffect.c b/net/sctp/sm_sideeffect.c
index 35f540fb15fc..e9c77577dc0c 100644
--- a/net/sctp/sm_sideeffect.c
+++ b/net/sctp/sm_sideeffect.c
@@ -997,6 +997,10 @@ static void sctp_cmd_process_operr(struct sctp_cmd_seq *cmds,
 		{
 			struct sctp_chunkhdr *unk_chunk_hdr;
 
+			if (ntohs(err_hdr->length) <
+			    sizeof(*err_hdr) + sizeof(*unk_chunk_hdr))
+				break;
+
 			unk_chunk_hdr = (struct sctp_chunkhdr *)(err_hdr + 1);
 			switch (unk_chunk_hdr->type) {
 			/* ADDIP 4.1 A9) If the peer responds to an ASCONF with
-- 
2.53.0

