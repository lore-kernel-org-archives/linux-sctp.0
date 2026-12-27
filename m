Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798392182;
	b=AnlP1Tw+dF4VP9dErPgGK/1CtFMeJG8BChKijHr2bX6t2Qv4v0h+7Dsl4rl5K3ism0v4
	 HyAYgzc3RbR5qPtUGLTOGwhYrEq9mgQhlQEvlP2NoPshpDyOr71CB+dbnWtBCLC5C/q04
	 4DTb0CCWg+0puBLiucLjmJF+OM5SqhofnguvpSnRwheG+6d46GbvrQkZbqOQIQfqsTHzZ
	 +5P+M/Rksb+7/RXzUuyiGPNN9GKe7/RSbYOMMaXUF3/aao4xNSbvTkIZ2YLkaxSlSdXSJ
	 h2TWaElSSLoC9B08WTwtrsUjH2ioAiMu+4TAeMxXlCcGeT09mnBemBY9WjGuCp86kYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798392182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gD0k4XXfOfbGhSwQ9nkbgKwql6lNPv16Wo03fYRwPuI=;
	b=014E1kWyerAPEnEFXT2aZuU2JE4Q6mgJWRvsz7Iqy2huBi4dWgZr/AaatXaiOy8hC3dU
	 QmhkrQXXDg8vHnuFR0JxOnR7GyhZ/ecSj3GXElyRRL4iuWrs1QTG1CWSuew4swbjwJwhG
	 /38VsEpxMOzO1ayckYo1CSFw2jX74/CEFzDm6dEzmyjHEczAAp25eNQIzs8bBvXOBYCKI
	 XVPb9FL+/yQAQTArbw1bzxfU6cj74e45NT2IwLVMMUhW/cOdKtd20q6dlVPE76OJ/OiOQ
	 UOC0keyPNMR2Cg3/B9oYCff6MHyiz3JRkVGo/AY+jvDMXv8VGbODjxzcukT02O+/Gnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sci5sCH0;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4637F606A31F
	for <linux-sctp@vger.kernel.org>; Sun, 27 Dec 2026 17:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4637F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sci5sCH0
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso1762786a91.3
        for <linux-sctp@vger.kernel.org>; Sun, 27 Dec 2026 09:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798392181; x=1798996981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gD0k4XXfOfbGhSwQ9nkbgKwql6lNPv16Wo03fYRwPuI=;
        b=sci5sCH08t60W4t1WwDKeXtwk/RH421kZNL0WJrltdf1Q2euNQ5Vua0O2QKrwhVAC/
         pPE47QWrp0i+fM6UzfKnboW/zlSjd7daUdXMJcJ7MKaN+cjXdOJQKwqHjtLimo2E5JON
         0V4lNRcWbJQIR+lfxnZ9ee9PqjyrgI2BmCCG7d4MALobzUrCPeJpuUVY1XQt84uHqvRw
         LVNTT/FCKiM+GEeZGL7J4Sgd0Zj9yxnP2GbTLaxtkyQUF4Ah2k7GoncG604UxlfJ8S5l
         SwDZU4yPwPJUflrhWvhKQ+/h1Wbe7HEk1KZyxz2Yn37enjQHyM5sGlD/1ntLzsA2cB1G
         eAXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798392181; x=1798996981;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gD0k4XXfOfbGhSwQ9nkbgKwql6lNPv16Wo03fYRwPuI=;
        b=T08T67V1efu3BHQ97JU7DH3HgAzxSQw351Z3n8khSZHVDUQEavkxLFwrF+tYWf9uwV
         GWuem3Ppnnrr1HxyihDagMS9cbUetLjZRJFjKyVhLFjorBCAjl0PCCBmfS7gnKpbZU0q
         JjTf3DDtCUeLs8HUfBY4z6sMdNyorC+bY0LVXrmmedHMHh2hJt1Y/59Seh6ns0AvGjB7
         qw/sTSlNqEk9w2S8I+FdVWmZR3IG5lY3tZWFCe7V5vAZ214AhjWnGfGwE8FCl2K1DgSx
         8faAL4oCQ7WHGYaoVPaJIWh8qzGTcnBw9WBilHONYHPBgv8xyX0BLSWCgMNzLkNxCZjm
         3O1A==
X-Forwarded-Encrypted: i=1; AL+hErFaZDGka71ArKMSU+QBpSqEQkrfgVy1V8/h9UURchLlwrdZMQg02Fx7NmP8E4twvBpxYlpenVO+67Yz@vger.kernel.org
X-Gm-Message-State: AB4q+uEN3nx17zu6meftHLNJ6//NkJAzxqZJz9RFXtS9MJqU0VHWPwzq
	wtGGO0aK64RO1xDGiOl79onzbFwyi/2gQKXt4/B1QGIWhJ17X5hvO41x
X-Gm-Gg: AZFdTZeoH9uwAfi6RRf07aSCKcGcP2xQaS7M8w+eA7ZPTdx9SMemT0GD+vuG+0fMbuY
	0uc9KoxxNEQaEwDOMPkBOVSJ1l8g0D0kB2n7AijYzNXXYH80G7+4ksYTfiK3aN1BZlBwKUxFUwT
	TFR3sHkhq6u/YQkXqlMAIclobY0PeMNHe2KBqKqxB3i38/eC71HfLHli6H48acp6u/ubdoHm/ta
	An7DLkJuw4vZ0wEjIx6dW26e9DrMijauY7k5X6JYy/iN0daQ8Xg2zrFsB21SeO76F2ZAFrR9CkF
	knDAdooxGGXDA3D10OLpDQdeSRj1DCXySAqTlA28o01PS0bwgdTYBdgnfqKGJZVFF8/9l2xWVUC
	tEGS5oJrx5nXXFz0qPch4egSlwN/qCTDuhddKGxszgtHsh6FLB7BW5vSHBVK626a2iMw3YVA19k
	5UGVsthDdEb7NdSPTs4hXRectlikFyUMvUN4puIzPDbDGWCR5yRp8Go2Ve3UfMMAhC0Rks802Zh
	5uMJGkgRrj+NMK573PAx8M2pZINcL1gDQoKuqzpQLXWsh+1zJHRyaMW9bVOn1YZOgAx3cCIKxay
	S40UX1xNwcGbBbLywZA3sW0xpRMTJLkDGgSUQGaQ69XgddZku2wb
X-Received: by 2002:a17:90b:39a7:b0:3ab:413:49b6 with SMTP id 98e67ed59e1d1-3bbbb7c8e04mr15040040a91.41.1798392180511;
        Sun, 27 Dec 2026 09:23:00 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb971ad0c3sm16252027a91.1.2026.12.27.09.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:23:00 -0800 (PST)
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
Subject: [PATCH net 0/2] sctp: fix restart on a closed socket in SHUTDOWN-RECEIVED
Date: Sun, 27 Dec 2026 17:22:51 +0000
Message-ID: <20261227172253.4105668-1-w453y.me@gmail.com>
X-Mailer: git-send-email 2.43.0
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

If a peer restarts an association in SHUTDOWN-RECEIVED state, and the
socket has been closed, the association goes back to ESTABLISHED: the
peer is connected to a socket that nobody can use. This was fixed for
SHUTDOWN-PENDING in 2014, and for SHUTDOWN-SENT in 2020 [1].

I found it from this message, seen once in a long test sending SCTP
traffic between netns:

  IPv4: Attempt to release TCP socket in state 8 000000006c59a49a

It can be reproduced with clients using a few source ports over a link
with some loss, 6 times in 50 seconds here, or with only one connection
in the new test.

Tested with virtme-ng, KASAN and lockdep enabled: the new test fails
without the first patch, and passes with it. sctp_ifwdtsn.sh,
sctp_vrf.sh and the functional tests of lksctp-tools pass as before.

[1] https://lore.kernel.org/netdev/20200520151531.787414-1-jere.leppanen@nokia.com/

Abdul Wasey (2):
  sctp: start shutdown on restart in SHUTDOWN-RECEIVED if closed
  selftests: net: sctp: test a peer restart in SHUTDOWN-RECEIVED state

 net/sctp/sm_statefuns.c                     |  13 +-
 tools/testing/selftests/net/.gitignore      |   1 +
 tools/testing/selftests/net/Makefile        |   2 +
 tools/testing/selftests/net/sctp_restart.c  | 177 ++++++++++++++++++++
 tools/testing/selftests/net/sctp_restart.sh |  71 ++++++++
 5 files changed, 259 insertions(+), 5 deletions(-)
 create mode 100644 tools/testing/selftests/net/sctp_restart.c
 create mode 100755 tools/testing/selftests/net/sctp_restart.sh

-- 
2.53.0

