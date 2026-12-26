Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798329283;
	b=k+4wKxSWxS2MVNRglPPtQhaWY/jnCe5P8tdaWTFGMBCSreVnVOWoQYkmaSjATAcSYW2D
	 ddQC2o5hL0HVVTDIxD7g+kkyBjp3crDyqNxM/FgtdA77QlDqwyyGHXA+CdOASDiT6cbCQ
	 IVTKX2Vxe32aoRZuJZSSY7SRd38GNU87mFn7XgvZO1m3s0KySNmPbCV9fLwwFspRy4ew6
	 jVsHE0PRkCtK+PyLdnps/59BXgxYzpnoORXrOV0DW5dtcX8q0ycrsevTZ7KVqPrsxbe7p
	 Nq4N8y2+YR11AVa9msudP/LqqjH1Pq9jLyDSp2Jcc51CmfARJmGwh9Kz6EzVu7Abc4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798329283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=asDrIHb9oOJU15DNWz+bIhmHkn30DlcwONbdLicjbQE=;
	b=QFdY9+g3LM6oEfgozXvAgcCD4VlCHoT7gPykOf1eVKNAZE14qaLgwHOaTUJe22mKVB7F
	 od/pinx5lWl1Rf9DPN3HO5KqY0OLXulqimBCHXGuDkCNW5MWcqCDfQpx2Z5N2eE8X0frX
	 dYdOAM1NJD5NYo0wB4+td+yHH+9eZR6CVDskIYCZS4hKDYZDlcl1FaSFaxcZfJGJs6TC5
	 aJW3rLMzmEAY2X/fkdAHYE8jxwCSyH/NqKY9aCRtug2NJvuporctbIv+maxTUrtEPFt9g
	 oQzSGJDofaI4GGTUcJ6FQ1lgPpJEI3aXDOT0nQJQgD86ANVoM/8mT45kAG9lwn1p5Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zACzR/5l";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B54A606A31A
	for <linux-sctp@vger.kernel.org>; Sat, 26 Dec 2026 23:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B54A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zACzR/5l
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so6056529eec.0
        for <linux-sctp@vger.kernel.org>; Sat, 26 Dec 2026 15:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798329282; x=1798934082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=asDrIHb9oOJU15DNWz+bIhmHkn30DlcwONbdLicjbQE=;
        b=zACzR/5lCp2Qks4uDv3VVIQb3BKmczRBb+ITUwXUM0v75FnFvGwjqsbUmSgf/uYyiF
         y/zOhKN275VSltAbCBZ9qSSDJAyyKoWciwys2Euh6FzbgWVBefjbCUM15TQTsdcD1HNu
         T3fJwo7hVlHYSwRRur77ClR5YPDog+UZFoqOAq4YgTUrJkBo93n/Lxd8juwmiFLuPa8S
         9fMBSm3e/2XVGVykkCG+BFGuu3tidfCDjsvTxH+2nduyktnCI5ZHp6ELrhC84jTF7jt7
         lH5TBm2NwRbhFsJcE3tzlMRQiuYM0HrthE2AjLAZ5Zzj8Q/+pDBFFx/GVH1mW99tiwDX
         NCZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798329282; x=1798934082;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=asDrIHb9oOJU15DNWz+bIhmHkn30DlcwONbdLicjbQE=;
        b=qoYmDRsfyEecx3wkjPe3kbCC6OPfUetF4cs6Vo6Ndby8uyyDPvaHqwzwf/tAS+bjfj
         DLfme6eETd21DFEMs2ZmHgtN3pel4Rbak1HXAoVSWCM6TE1fbPfooQ5pgzT4vx8UttFb
         HVO3DqnQ5wwgr6ct98GjT6YLabK33P65ZkS+R6MAzQkW5rp+tPiUJnddqPbcqfTEC9l4
         VlqZTUSHFRGcSBiXNMHou6uhFfegAH1BOrBN0ezFxp8CKZGyGQ3sODWJvB9P7WFcFSH3
         +xRTzzxCLxtDG7jGuDV1oWK4VbQnGu2AJvSDgYzWyGiqWc8gcAna3l+9y2yp90HeSdW6
         Tiug==
X-Gm-Message-State: AB4q+uHo4YbQ5ffuppLYuBW05iuoJXqTyJtVsZp0UbRPX34ocKGDxWft
	gTW8ZZsqMwYZge/Xid2PhShxmWcJ1OnWVsWVfeQupErRJcZ4fMOpYnnn
X-Gm-Gg: AZFdTZdgZtEvrX61q7nQQeu2v6AzjSoiPkf2FtdmFk0Vkm2N5bsahOvFg9PCcPo22Ui
	QvGPlRZjfH3nKpgVjcJlcSKjQ7GwO0SwXqwmykpCXCdXpYy4V3vCHzq9hRB01L42lc7x/BJjm0K
	Hz0ZY11pTd/5ZAUMkS8i4wQToDa9E4eu/XnVFJFvjohxMK1Va+f84mLMym/3DdqW2zsemMA7DO+
	uuidrlNMqRrviXpGjMCkvkllIjHVw3og6mz35uwrQsx2k8fqIQwd3+GnfvVPus+YC9JVoPCsu1g
	8hpVgkqiQxIgmECoiJTT4sRlhrWudx4VNiMmhL4WDXMRfGvdB5Zqz8qKO1dxhWJwit3YrheLAfh
	vOzNLL7j/0dmYs+Rm0yEx7IqlSn1zAiB0vUBAbgJCRYCXNeP8+b6L84mKNMXgYzL/sBzzVsBTwK
	nT6wBxm56wQRnIwYBMb+02DIgyK2Szo4PsjfpmCJpZA4cJ7ls/p5JnYD/q/bvDl/hCKt37mo+K1
	w5KGVf7qiQ/ZE6Fll0CAwMR9n1TPiOXfA6ae4n72rD/S/DONDplh+14uFMW5mjhCI0PUKNyYmdN
	/38qAAM0ORybL6uQJNestt98RxdNtR8OdSA8Rr95j6liTw+sU+9pW4DW0yM7NchKMwJZrlt2cMi
	fRbTTL5KQZqyIadAp7hqcg5FrBx9l4gKmqnL74YQEHznNNq27BKbHbvM7mWszqibogjLd2DxiA/
	XnDg==
X-Received: by 2002:a05:7300:fb85:b0:38a:c08d:78ea with SMTP id 5a478bee46e88-38b27b00436mr24219665eec.32.1798329282221;
        Sat, 26 Dec 2026 15:54:42 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm34998767eec.8.2026.12.26.15.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:54:41 -0800 (PST)
From: Austin Schuh <austin.linux@gmail.com>
To: Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	linux-kernel@vger.kernel.org,
	Austin Schuh <austin.linux@gmail.com>
Subject: [PATCH net] sctp: take the RCU read lock in sctp_bind_addr_state()
Date: Sat, 26 Dec 2026 15:54:38 -0800
Message-ID: <20261226235438.466890-1-austin.linux@gmail.com>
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
Content-Transfer-Encoding: 8bit

With CONFIG_PROVE_RCU_LIST, an ABORT that arrives while the application
is using the socket can trigger this warning:

  WARNING: suspicious RCU usage
  net/sctp/bind_addr.c:419 RCU-list traversed in non-reader section!!
  1 lock held:
   #0: (sk_lock-AF_INET){+.+.}-{0:0}, at: sctp_setsockopt
  Call Trace:
   sctp_bind_addr_state
   sctp_sf_do_9_1_abort
   sctp_do_sm
   sctp_assoc_bh_rcv
   sctp_backlog_rcv
   __release_sock
   release_sock
   sctp_setsockopt

sctp_bind_addr_state() used to take the RCU read lock itself.  That was
removed because its callers were thought to always hold it, as the
packet receive path does.  But if the application owns the socket when a
packet arrives, the packet goes on the socket backlog.  release_sock()
processes it later, without the RCU read lock.

We found no way for this to cause more than the warning.  The backlog
runs with the socket lock held, and addresses are only removed from an
association's list under that lock.

Take the RCU read lock in sctp_bind_addr_state() again, as
sctp_bind_addr_match() and sctp_bind_addr_conflict() do.

Found by the tests of our userspace SCTP message bridge application, on
a kernel with lockdep.  A small program that aborts associations while
other threads call setsockopt() on them triggers the warning on net/main
in every 20-second run, and in none with this patch.

Fixes: 3cab2afb149c ("sctp: remove rcu_read_lock from sctp_bind_addr_state")
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
The fix and this message were written by an LLM coding agent (Claude)
working with me.  I reviewed them before posting.

Tested on net/main in a virtme-ng VM with KASAN, lockdep and kmemleak:
the reproducer above, sctp_ifwdtsn.sh, sctp_vrf.sh, lksctp-tools
func_tests (v4 and v6) and the bridge's own tests pass without reports.

 net/sctp/bind_addr.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/net/sctp/bind_addr.c b/net/sctp/bind_addr.c
index 31737f144c7f..0b20dac2df1e 100644
--- a/net/sctp/bind_addr.c
+++ b/net/sctp/bind_addr.c
@@ -411,19 +411,24 @@ int sctp_bind_addr_state(const struct sctp_bind_addr *bp,
 {
 	struct sctp_sockaddr_entry *laddr;
 	struct sctp_af *af;
+	int state = -1;
 
 	af = sctp_get_af_specific(addr->sa.sa_family);
 	if (unlikely(!af))
-		return -1;
+		return state;
 
+	rcu_read_lock();
 	list_for_each_entry_rcu(laddr, &bp->address_list, list) {
 		if (!laddr->valid)
 			continue;
-		if (af->cmp_addr(&laddr->a, addr))
-			return laddr->state;
+		if (af->cmp_addr(&laddr->a, addr)) {
+			state = laddr->state;
+			break;
+		}
 	}
+	rcu_read_unlock();
 
-	return -1;
+	return state;
 }
 
 /* Find the first address in the bind address list that is not present in

base-commit: d1073e098336e9e00a8621ca7b39ea029e87bc31
-- 
2.47.3

