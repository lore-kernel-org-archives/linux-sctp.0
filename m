Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035864;
	b=G8ygvh3J6xKmu2bbC8W7tqCBeYAfD92ZYdBQKHtfR15H6hmdeWJbwzEqoPZO7GE/0Qla
	 aw1wzmj1tPtX7ylgV/ZVCYtS2ViIrod29B4fqdcVlcqXZJE7RS+4JIF4GFN6DUaeOx9Uu
	 FpPTIm6QBOwhpE9fOJYNyiOeuY9tsaMt0/aQJhATlgxQgGeSW4Q6xv3KkKK4Duxc5x5Ip
	 OkP4fIQMP0EYfVhQCbvecP4L/nyi4GVGfKOZHY004hGmDP5EYUOooqd1ErZ5Aap9CH4q/
	 FxKv3jMbCR96qizbXtkTDSqqSr6hBeH19qmOgNageVAYhHQJHwjAVG5UU40f/cQPHdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035864;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=E9CVynGfjaosfOmFqXDBXj8zn/dIjz42v6i3GcqEbRM=;
	b=i75K4gUVhgmkufx1bs7T81UNUIDFs/wVUPo3auOXWo8skBBcEos2JC8M5MqyfHXYyXeZ
	 Fq/CHjfAK+DvF+zm+gNaJsRS+OxzIrfmg2wE4cvB9H4gz7wX01hiZl/3MLzlUca+DgGGD
	 /kIDIfn09/ol/JyQeUapEE+TJWgfoxjBthQoqu9aE79pHg0yogrLUFxOoL+TGuaHbdVLL
	 ODMxNDAminmrrh45z2P14SOLw5gKS1446vvxeeIQkti0zcXg8/YPQD2aPcZgRvuF9qenK
	 Nf8jZwOrkM0c+lvaRazFgrRyKhkmmLxeweQSlD6JzazWMxR/HnLKEIoFzuNuVb995hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b="p5f/761G";
	arc=none smtp.remote-ip=220.197.31.6
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48AA5606A336;
	Wed, 23 Dec 2026 14:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48AA5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=p5f/761G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=E9
	CVynGfjaosfOmFqXDBXj8zn/dIjz42v6i3GcqEbRM=; b=p5f/761GDoheKMwqTM
	GTnllib0Fv/eG9kDvnBsUH+tbCc0owPi67b6OyHePLuHSCENvKPi9XDAmzk0k5Gp
	/jO2zF3UiTNV55atuA4K2oFBC7rgTi+4tDDOEB42dyVtMcl0lQQqZ00meg7Lr2U0
	oz+aMR0yxkBWyHPHVKUAPhSPg=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD377xv2StrPy5yFQ--.61267S2;
	Wed, 23 Dec 2026 22:23:44 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	MingXuan <omeux327@gmail.com>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH net] sctp: pass af->sockaddr_len to sctp_add_bind_addr() for stack addresses
Date: Wed, 23 Dec 2026 22:23:43 +0800
Message-Id: <20261223142343.974201-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD377xv2StrPy5yFQ--.61267S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAF17tF1kurWUAFW5CFWrAFb_yoWrWFW5pr
	Zxua15G345JF1rWr1kCF47Ga1rCw4kt347CFW8CF1S9FsxXryrtw18KF4jv3WDAF4kCFWj
	qrW5Kw43tr4DCFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0p_NVy7UUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBqxE4v2sr2XGhIwAA3X

When adding an IPv4 address to an SCTP bind address list, callers should
pass af->sockaddr_len to sctp_add_bind_addr() so that the trailing bytes
beyond struct sockaddr_in in the kzalloc-allocated sctp_sockaddr_entry
remain zeroed.

Currently, union sctp_addr is 28 bytes (sizeof(struct sockaddr_in6)),
whereas IPv4 address helpers only initialize the first 16 bytes
(sizeof(struct sockaddr_in)). Three call sites populate a stack-backed
union sctp_addr (directly or via sctp_init_addrs() in sctp_rcv()) and
then pass sizeof(union sctp_addr) (28) to sctp_add_bind_addr():

  - sctp_raw_to_bind_addrs() in net/sctp/bind_addr.c
  - sctp_unpack_cookie() in net/sctp/sm_make_chunk.c
  - sctp_send_asconf_add_ip() in net/sctp/socket.c

This overwrites bytes [16..27] of addr->a with 12 bytes of uninitialized
kernel stack memory, which inet_diag_msg_sctpladdrs_fill() copies out to
unprivileged user space via NETLINK_SOCK_DIAG (INET_DIAG_LOCALS). The
other sctp_add_bind_addr() callers either already pass af->sockaddr_len
(sctp_do_bind()) or copy from existing kzalloc-backed sctp_sockaddr_entry
lists, and asoc->peer.transport_addr_list (INET_DIAG_PEERS) already
copies only af_specific->sockaddr_len in sctp_transport_init().

Pass af->sockaddr_len at all three stack-backed call sites so trailing
bytes in sctp_sockaddr_entry.a stay zero-initialized at the source.

Fixes: 133800d1f028 ("sctp: fix copying more bytes than expected in sctp_add_bind_addr")
Fixes: 8f840e47f190 ("sctp: add the sctp_diag.c file")
Reported-by: MingXuan <omeux327@gmail.com>
Closes: https://lore.kernel.org/netdev/20260730023309.21654-1-omeux327@gmail.com/
Suggested-by: Xin Long <lucien.xin@gmail.com>
Cc: stable@kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
Note: MingXuan <omeux327@gmail.com> previously proposed clearing the
trailing bytes on the diag output side in v2:
  https://lore.kernel.org/netdev/20260730023309.21654-1-omeux327@gmail.com/
This patch implements the producer-side fix suggested during review by
Jakub Kicinski and Xin Long:
  https://lore.kernel.org/netdev/CADvbK_f6qcqPj=YqFDfkgYzzw+wJp9k5fkH1jjgM6xn1rQggJw@mail.gmail.com/

 net/sctp/bind_addr.c     | 2 +-
 net/sctp/sm_make_chunk.c | 3 ++-
 net/sctp/socket.c        | 2 +-
 3 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/net/sctp/bind_addr.c b/net/sctp/bind_addr.c
index 31737f144c7f..1b9bfac17816 100644
--- a/net/sctp/bind_addr.c
+++ b/net/sctp/bind_addr.c
@@ -294,7 +294,7 @@ int sctp_raw_to_bind_addrs(struct sctp_bind_addr *bp, __u8 *raw_addr_list,
 
 		if (sctp_bind_addr_state(bp, &addr) != -1)
 			goto next;
-		retval = sctp_add_bind_addr(bp, &addr, sizeof(addr),
+		retval = sctp_add_bind_addr(bp, &addr, af->sockaddr_len,
 					    SCTP_ADDR_SRC, gfp);
 		if (retval)
 			/* Can't finish building the list, clean up. */
diff --git a/net/sctp/sm_make_chunk.c b/net/sctp/sm_make_chunk.c
index 22207ac4de14..cf5b5d390ac4 100644
--- a/net/sctp/sm_make_chunk.c
+++ b/net/sctp/sm_make_chunk.c
@@ -1882,8 +1882,9 @@ struct sctp_association *sctp_unpack_cookie(
 
 	/* Also, add the destination address. */
 	if (list_empty(&retval->base.bind_addr.address_list)) {
+		af = sctp_get_af_specific(chunk->dest.sa.sa_family);
 		sctp_add_bind_addr(&retval->base.bind_addr, &chunk->dest,
-				   sizeof(chunk->dest), SCTP_ADDR_SRC,
+				   af->sockaddr_len, SCTP_ADDR_SRC,
 				   GFP_ATOMIC);
 	}
 
diff --git a/net/sctp/socket.c b/net/sctp/socket.c
index e97eb78e202f..8e2dbc46fbc0 100644
--- a/net/sctp/socket.c
+++ b/net/sctp/socket.c
@@ -675,7 +675,7 @@ static int sctp_send_asconf_add_ip(struct sock		*sk,
 			af = sctp_get_af_specific(addr->v4.sin_family);
 			memcpy(&saveaddr, addr, af->sockaddr_len);
 			retval = sctp_add_bind_addr(bp, &saveaddr,
-						    sizeof(saveaddr),
+						    af->sockaddr_len,
 						    SCTP_ADDR_NEW, GFP_ATOMIC);
 			addr_buf += af->sockaddr_len;
 		}
-- 
2.43.0

