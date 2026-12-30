Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651681;
	b=S8hwtRwwx1/NWdrKFsey6LRptRDKMtBGanZLnIqxEdmAvSq+VymffQGx7alnWap9FMty
	 UniwFWVeTnfiKzIw5e6Q2GoR8147ZrG9+Rerba/4ypOEXzJEl9p+5RsmRDI3TfqjZbA1Q
	 zubbMaRIVtWuqKaeYT2YkO92s+A8uMlPu4zKgVpfHbou7/1c7jDE/N4sDIyi1BxfRYBuH
	 RkaOBV6ZV0f9+So1Z1goR7j7ey01yvnefW526wuqttuIUUly71y8JEVRwY947I5wIoT//
	 z2Pflc86Gs6HMvwReuU90wF0JSau4b/+5B+FHs8raogfd57cCDVv2AUWUg2yobf6tCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L+0lR0cOlJhLshhOLm6/cRvsVqPHRackXjTxQTskGVE=;
	b=fODcSpPszW5a/syGavvSzQJyH0Ettopp0PThgXpvwL9JskZ3PywFzxZTc/ZjSvs8gaC1
	 sjzaZwKRWdt62UqWeqQ/V7t2KDoxFObhPJ7ZI0P600OeGDJsoyV9LGuMljYG0h69XC4ER
	 C+yrXCDatscH7Ed0uzRLBOaakQQnl0GK+8MH8RFpEGQyrInm6OgUJXRexnjCZvZSgywGe
	 J5yYBq0E7g1+zB8KrZWBzCF9DUoIgrM8DtyDuD9Aq4g2QScpYdlDLGO+7D+IjHrX/qRyB
	 3bvWCAWrlRwxahS2DbbKj/U4uakS93dAC8yZS8RcsfswykdskUwy8Sp1ogijKNzEBNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOAlBrZ4;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F373F606A686
	for <linux-sctp@vger.kernel.org>; Wed, 30 Dec 2026 17:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F373F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOAlBrZ4
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so3488257a91.2
        for <linux-sctp@vger.kernel.org>; Wed, 30 Dec 2026 09:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651680; x=1799256480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L+0lR0cOlJhLshhOLm6/cRvsVqPHRackXjTxQTskGVE=;
        b=zOAlBrZ4TVub+KY5rL+9jcJklKciVac36kWcjb8sX5Xoetl7TAS7LjZI/QddJLt31k
         RbR8auZTpCQhJCscQMsVsQdmFPfjtjN1v2tscK3UJ8ju9yWamtNceE9cIsOWU+/Jf4Tw
         +s7DDvNEIR9kpHe0sRHRcl591zcp8hGnkeX7k2vyXX8BX4pYyj+XUulCv84HWELW5673
         pjMaQk+T71YRNEPMi8aA7WV1dNH6E/5HmYNSH999jjF+PVvJU2C9XhNx7XQk+0IR3hLD
         flkJah3oY/+3OKs6xGbc90+Nv8NuhiiSBj5ZfqzFvhEH5zM7zepjbQSeAxas34norBok
         wtew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651680; x=1799256480;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L+0lR0cOlJhLshhOLm6/cRvsVqPHRackXjTxQTskGVE=;
        b=PTfinG7yG5t3LQAWl+R2BCdMxPoRgYXBU4Gb+X8ctqcPcmad5rVYIzo50XiTB6VMhE
         JAVhvSAmEXyjVg/qeIKSOCQrpOjR+FYXZbuRtpWGOrRQxRDDyXpRcTuzrQqHY9udUuGp
         dgh4oIcoOYeB9P36XY/LoENORM0KNrp92f/6P7NEilhFtibOSbNVFRS28XvNv1H/cmaC
         Z7FV8R5YuQQtq+OIMz1bV52JLVAb/JBSsH/jnDBj2902pfcKflPkjO1uXv5XYUxxMcb4
         +J78x5Htn12k6wbiGdbo8lABqXQUwH3T/Zi2uR1lExxYk3AueAoZtYX9L5bAixSjHqZH
         P2jg==
X-Forwarded-Encrypted: i=1; AL+hErFyWdmMc5e5GMMRI2NsR6HHVG9AuffowpVpqFW0NcSqA2jCXuuPFLcHFoLkAzc3uVDeZT7cOtPia19m@vger.kernel.org
X-Gm-Message-State: AB4q+uEPKNhkurRSjYLUmpz3uhH/CB+oKWZozsY5PYKVmjAU60ijWCCJ
	0G4H45qak8yKzlp/8PJeZHYCsAUQNv1v6kxC0TN5fEiPyr+ovO9FvXpB
X-Gm-Gg: AZFdTZdrsARNnuhOtJ0ZEbBLbAF/sURxITxTJKPvauHPgAcfhFAveMMiwOgyLBW42O1
	9lWe/Z7PkWfD5nkxdEyociw1nVZDJcpS5+8F/n71CQWIdd+XOXU+GWLliN1TbJhBMwAq5K2RdEB
	ll0+gG/NlNyzEZiyrs68ZGhtfdDC9N+juGKRmhoUaT0mBeXHC3zd2W5gTjsPZvxIbjH0b+FOZ6i
	H88n5ywfjVifUQCx8d3drMe16LCwi+CiDLCV4ig9fTPUOHvIXuH7z+HklOq83hexLM1NrA1KQqR
	mpARr0if9ysXpoXjUu2O9oDKZkHIUrVSzMm06tP/XNhQ+mr2UKRK27YlC+Tls70si1oqNH0m7X2
	4mXE3Y7X1HOkiUcV4/9hjcohe9MFZ71rZTaKmOEk7XproNRD+7TvDScSy9H3yFotpAyQ5mVrLV/
	ty7IMsh5rQx9zdCtMqhYgp2B4tU0wu0ikap8gVh2ndKHDLQqMneRrRQ6A+6AtBJcE2ABdkikNfE
	TE08tDxnl6d5woNDljDXl/wgt9kqgog4i1uoDg3IJQjgNjWKjLcmq7/ZBZet483/Qj3scErirZh
	sye4VUDIvy/KAL/2bnftivq17Dekrs4cteD7+aWcDCjYD0Efhvvt
X-Received: by 2002:a17:90b:1847:b0:3bb:71fe:c159 with SMTP id 98e67ed59e1d1-3bbbb8e2c22mr21447991a91.57.1798651680245;
        Wed, 30 Dec 2026 09:28:00 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcdd41d7d7sm6853644a91.16.2026.12.30.09.27.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:27:59 -0800 (PST)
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
Subject: [PATCH net v2 0/2] sctp: fix restart on a closed socket in SHUTDOWN-RECEIVED
Date: Wed, 30 Dec 2026 17:27:50 +0000
Message-ID: <20261230172752.26618-1-w453y.me@gmail.com>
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

If a peer restarts an association in SHUTDOWN-RECEIVED state after the
socket has been closed, it goes back to ESTABLISHED: the peer is
connected to a socket that nobody can use. This was fixed for
SHUTDOWN-PENDING in 2014, and for SHUTDOWN-SENT in 2020 [1].

Patch 1 does the same for SHUTDOWN-RECEIVED, patch 2 adds tests for it.

Found in a long test sending SCTP traffic between netns, which ended
with this message:

  IPv4: Attempt to release TCP socket in state 8 000000006c59a49a

Tested with virtme-ng, KASAN and lockdep enabled: 3 of the 5 new tests
fail without patch 1, all pass with it. sctp_ifwdtsn.sh, sctp_vrf.sh and
the functional tests of lksctp-tools pass as before.

v2:
- patch 1: only check sk_shutdown on TCP-style sockets, shutdown() on a
  one-to-many socket can set it without shutting anything down (Sashiko)
- patch 2: test one-to-many sockets too, check the state of the
  association, and don't take every error for a shutdown (Sashiko)
- rebased on current net

v1: https://lore.kernel.org/netdev/20261227172253.4105668-1-w453y.me@gmail.com/

[1] https://lore.kernel.org/netdev/20200520151531.787414-1-jere.leppanen@nokia.com/

Abdul Wasey (2):
  sctp: start shutdown on restart in SHUTDOWN-RECEIVED if closed
  selftests: net: sctp: test a peer restart in SHUTDOWN-RECEIVED state

 net/sctp/sm_statefuns.c                     |   8 +-
 tools/testing/selftests/net/.gitignore      |   1 +
 tools/testing/selftests/net/Makefile        |   2 +
 tools/testing/selftests/net/sctp_restart.c  | 244 ++++++++++++++++++++
 tools/testing/selftests/net/sctp_restart.sh | 100 ++++++++
 5 files changed, 353 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/net/sctp_restart.c
 create mode 100755 tools/testing/selftests/net/sctp_restart.sh

-- 
2.53.0

