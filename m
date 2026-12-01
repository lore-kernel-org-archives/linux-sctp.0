Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103737;
	b=111/wr4KiPxGN2wHc7lloKZla91fBDJ+fxHfo04LCm4aPWDYnkv6MdyERFmEzCLOI0Ei
	 n4Tk0Ue9KZjvp9y63ZJ8yspXFlBmzAJ9v/ahlA7wcr8ihV/8aPrLsoOGetGhHQDG6s64b
	 VK2ddkAdqpuYTtJHygPRBcCaAed3cM92y9eKFONUCidyt3jrrR5WTJX56xIWoAsS4NUsu
	 L2IkEGfJc42A/DYphrr1woriFD3ofl2UI5fsYTT6DkrOiwOQWRhiBP+RLuUf/PaDdANAZ
	 xFxKttndIZLWkGfBV16loLYN2tU4A6KU3itMFTC2KafBr9XMY5lLj/7Pm35ZBcg7VBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DVOp2/7oJMuYun1sdEFIyfg90A4WOwXDvKg4uTyJrJg=;
	b=Go47K27+ycm77GXHL0TDovC9gwzw81SQ3xNOrcAg2IEMdTigBW8Hoyz7CGCNNMG9nq9u
	 8WyLtTlRrmd5MQYFD6Ad8U0nAp2+I6I5EK+/xieX9WfLCOR6bIDC/AEGO7d5ZELDVHlKD
	 1Yuz3rIfJLxN00glCHwdsfsv7LFN85H+G0gqQVeXm3C8jKUhBXTwpM9ccvD4i0N5Mj0sW
	 3GMwBCWzB5hrl2PO76Qx53FbSFGl+CnPycIArtGvrHa/pa5843MQblAOclOKDEX3sLw5G
	 ZiunnGkYroZyyVEnZhAtITdHIVuaTKpb/ZxJ4WzBQr5PLRkgdMZHQjSfL6n6BSy1V4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWdtWHek;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7015606A325
	for <linux-sctp@vger.kernel.org>; Tue,  1 Dec 2026 05:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7015606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWdtWHek
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b40d23e1adso7415022a91.0
        for <linux-sctp@vger.kernel.org>; Mon, 30 Nov 2026 21:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103736; x=1796708536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DVOp2/7oJMuYun1sdEFIyfg90A4WOwXDvKg4uTyJrJg=;
        b=uWdtWHeki7fc4n0hggl1b/YmVrv1faZ++YiXSMuCpJoOeGpv5UjoF3ymnVWnjNd41G
         UlUJe7krbRalT6HOaxL81HyC6nnmLGvYIdcW81cVbq1q77U+cs/0oIK+Dxal0m2UNWVS
         79QwHcRe/6pl+hdIN/DbjQIvHTMuLi/OAMTei0yEOhqCm3EYYkKDfXIuQPUrLjNd/ghb
         ZUAsIjD4jt/Un+y3TPLcPpOf9PzXGIwwsTwJMBoPW2EYi3Aa4Fn0qej4pz9RQ81O0pT9
         i2sPqf1m0RcNquMDl8fLfnkQ95v9XNoI82odKxp1htt8PiYralQbXGrdARD0AAWYfC/x
         QRPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103736; x=1796708536;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DVOp2/7oJMuYun1sdEFIyfg90A4WOwXDvKg4uTyJrJg=;
        b=KAsB29EApe4yghJEM6hiWRpGnX6QrIrFpWIgXxeMA0rOSzlanmtFn7gv3TgB12kcET
         322HEjeHpOUBgkCRePkUGBg8bsJ0gk6AgVB3NY6KPeJq7J/cyu/WuLZ5ZLYfJZrGS7hK
         VqUzAvQwMSDXvbW7rbVDG3f7oU2+63AYjzm1Mr/qSOX81rkRoqFhdQY5eLqWErE2tY8t
         4rnS4VNPOzLyBmTECcqc6f43Rrtr5ufZMKbBgwmSELDzgdXCJBVDyQLU5XsIm4DHLXUS
         awiJeDl4qfrwhoYRw4GTmTojT5cnbdOYuvq0r1G2uaJbmUMOwLmwIEqhO+oFs76WK99a
         XPBw==
X-Forwarded-Encrypted: i=1; AL+hErEqZ+VNedVD0E5UZiBq/4GUN1nOM9k+aU1G2k8XHZnUpa3w8wtScOjWC03U4fgXeLrxWqLotVjmbkPO@vger.kernel.org
X-Gm-Message-State: APuU4Z+EYrHVtAXpYZrGw49KiBnSalSZSRFfxIhmGCJIOWh9TFgMEX8R
	wSKFEJAXJ1PQMhkGg6L3Vlmd3k8ucgFG/iEecwd0QMK64gq593Jv12WnWsr50mLG
X-Gm-Gg: AZFdTZc+5JafwtC6q77prPmiJNq9X16XcNMzetniFhgLO1HxL5xuynLnkswlthc6PyB
	A/ktbUj6YIA02eW0d3dV8zGDx82aJW7ZNeD3OPfDF3J1EuCnEEvGs0gEJDU4KOIHo93E5OZjUIZ
	nwAVH+4QmBlUzc5uyz30YwfTeflQjLNVlFdZXHuvCFHaKFgPmQ7KbsO3359wO2OdshURkX/SswT
	d+VY52bnRhWNsLh2iU/AjULEQ48/mFPkD9hIVJNBwsItdzPp4cKx+DqX+Uhc3g1LHwJ9N/EPr4o
	wzTN2caiS5I4hwn1GL36hxBLaslQ86KNi/0denHfupRavq42kjMTOVpPiW+nOstWNNfpnMkHWo1
	b1MeXHT5FbnXgE7V5vU2PHjkKLxfhBpQwQKah9ryFFIA2q/5H/jX5T65i1Za0TRHHv3qxOQuG4u
	OP2bJlaSjV+k7GVLkMQxrFC6GiwGHvf5ve//1Pa317RCgze+UClL34pR6zT4r66txSbx7W+wbr0
	xHfXFaAZ2kfRfOz8IUHUp/KI/XK3tv2+84BH4gxR1DAYxX1ykAZfJQWoaBkHjtvFzvSHjZSoyzg
	vYFcgiIwRy1RtYNgdrV9GS0VaMCVCTg=
X-Received: by 2002:a17:90b:1802:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3b41c92c569mr39798853a91.34.1796103736015;
        Mon, 30 Nov 2026 21:42:16 -0800 (PST)
Received: from io.local ([159.196.197.79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b21e19fsm21978329a91.0.2026.11.30.21.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:42:15 -0800 (PST)
From: Jamie Bainbridge <jamie.bainbridge@gmail.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: Jamie Bainbridge <jamie.bainbridge@gmail.com>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: [PATCH net-next] sctp: improve memory allocation patterns
Date: Tue,  1 Dec 2026 16:39:37 +1100
Message-ID: <610167b27c7b303afe9650a950161becf890b48f.1796103100.git.jamie.bainbridge@gmail.com>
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

Much of SCTP was written before helpers such as kmalloc_flex() for
safely allocating structs with Flexible Array Members.

There are also some instances of allocating an object using the object's
literal type as the size, rather than dereferencing the object type.

Use modern alloc wrappers and dereference types where appropriate.

Annotate sctp_auth_bytes.data[] with __counted_by() to enable checking.

Use a macro instead of magic number in endpoint hashtable creation.
Only set the global hashsize if allocating the hashtable succeeded.

Tested under KASAN with tests confirmed by gcov to exercise this code.

Signed-off-by: Jamie Bainbridge <jamie.bainbridge@gmail.com>
---
 include/net/sctp/auth.h    | 2 +-
 include/net/sctp/structs.h | 2 ++
 net/sctp/auth.c            | 8 ++++----
 net/sctp/chunk.c           | 2 +-
 net/sctp/protocol.c        | 4 ++--
 net/sctp/stream.c          | 2 +-
 6 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/include/net/sctp/auth.h b/include/net/sctp/auth.h
index 85efa65d3912280b0e93ea7fb34bc32dc96ccc48..84e0a9f3405b1f11014c7587a297bd7979626cd4 100644
--- a/include/net/sctp/auth.h
+++ b/include/net/sctp/auth.h
@@ -37,7 +37,7 @@ struct sctp_hmac {
 struct sctp_auth_bytes {
 	refcount_t refcnt;
 	__u32 len;
-	__u8  data[];
+	__u8  data[] __counted_by(len);
 };
 
 /* Definition for a shared key, weather endpoint or association */
diff --git a/include/net/sctp/structs.h b/include/net/sctp/structs.h
index b21f23b736fd20acef0bc8d79b1ee3821565f235..ba966eeee97b348ee8ecd970da1dd5397416fdda 100644
--- a/include/net/sctp/structs.h
+++ b/include/net/sctp/structs.h
@@ -138,6 +138,8 @@ extern struct sctp_globals {
 #define sctp_transport_hashtable	(sctp_globals.transport_hashtable)
 #define sctp_checksum_disable		(sctp_globals.checksum_disable)
 
+#define SCTP_EP_INITIAL_HASHSIZE	64
+
 /* SCTP Socket type: UDP or TCP style. */
 enum sctp_socket_type {
 	SCTP_SOCKET_UDP = 0,
diff --git a/net/sctp/auth.c b/net/sctp/auth.c
index cbeb8a87a17a7333986b9b168b89915012f20a84..2b9b3ca6b67406286787870e71d176b39970a853 100644
--- a/net/sctp/auth.c
+++ b/net/sctp/auth.c
@@ -65,7 +65,7 @@ static struct sctp_auth_bytes *sctp_auth_create_key(__u32 key_len, gfp_t gfp)
 		return NULL;
 
 	/* Allocate the shared key */
-	key = kmalloc(sizeof(struct sctp_auth_bytes) + key_len, gfp);
+	key = kmalloc_flex(*key, data, key_len, gfp);
 	if (!key)
 		return NULL;
 
@@ -82,7 +82,7 @@ struct sctp_shared_key *sctp_auth_shkey_create(__u16 key_id, gfp_t gfp)
 	struct sctp_shared_key *new;
 
 	/* Allocate the shared key container */
-	new = kzalloc_obj(struct sctp_shared_key, gfp);
+	new = kzalloc_obj(*new, gfp);
 	if (!new)
 		return NULL;
 
@@ -1027,8 +1027,8 @@ int sctp_auth_init(struct sctp_endpoint *ep, gfp_t gfp)
 	if (!ep->auth_chunk_list) {
 		struct sctp_chunks_param *auth_chunks;
 
-		auth_chunks = kzalloc(sizeof(*auth_chunks) +
-				      SCTP_NUM_CHUNK_TYPES, gfp);
+		auth_chunks = kzalloc_flex(*auth_chunks, chunks,
+					   SCTP_NUM_CHUNK_TYPES, gfp);
 		if (!auth_chunks)
 			goto nomem;
 		/* Initialize the CHUNKS parameter */
diff --git a/net/sctp/chunk.c b/net/sctp/chunk.c
index 5b889e89e9f2b6dbc089476b3f115bb99f10b229..65f38644ae0fb8803a7a226920711df819d4ef20 100644
--- a/net/sctp/chunk.c
+++ b/net/sctp/chunk.c
@@ -47,7 +47,7 @@ static void sctp_datamsg_init(struct sctp_datamsg *msg)
 static struct sctp_datamsg *sctp_datamsg_new(gfp_t gfp)
 {
 	struct sctp_datamsg *msg;
-	msg = kmalloc_obj(struct sctp_datamsg, gfp);
+	msg = kmalloc_obj(*msg, gfp);
 	if (msg) {
 		sctp_datamsg_init(msg);
 		SCTP_DBG_OBJCNT_INC(datamsg);
diff --git a/net/sctp/protocol.c b/net/sctp/protocol.c
index 27c26e12f95d82fc56f8ea4e0dd70f4218f8119a..6c9d32e9fcd8ff8f39d1a2bddc3ee8cb466d5ca8 100644
--- a/net/sctp/protocol.c
+++ b/net/sctp/protocol.c
@@ -1550,14 +1550,14 @@ static __init int sctp_init(void)
 	order = min(order, max_entry_order);
 
 	/* Allocate and initialize the endpoint hash table.  */
-	sctp_ep_hashsize = 64;
 	sctp_ep_hashtable =
-		kmalloc_objs(struct sctp_hashbucket, 64);
+		kmalloc_objs(*sctp_ep_hashtable, SCTP_EP_INITIAL_HASHSIZE);
 	if (!sctp_ep_hashtable) {
 		pr_err("Failed endpoint_hash alloc\n");
 		status = -ENOMEM;
 		goto err_ehash_alloc;
 	}
+	sctp_ep_hashsize = SCTP_EP_INITIAL_HASHSIZE;
 	for (i = 0; i < sctp_ep_hashsize; i++) {
 		rwlock_init(&sctp_ep_hashtable[i].lock);
 		INIT_HLIST_HEAD(&sctp_ep_hashtable[i].chain);
diff --git a/net/sctp/stream.c b/net/sctp/stream.c
index 30037d0ca160ec63ba1154ef6b142e589e2a2e84..19f10e4e099df650c4162b82c7a1670ce93cb930 100644
--- a/net/sctp/stream.c
+++ b/net/sctp/stream.c
@@ -326,7 +326,7 @@ int sctp_send_reset_streams(struct sctp_association *asoc,
 			goto out;
 	}
 
-	nstr_list = kzalloc_objs(__be16, str_nums);
+	nstr_list = kzalloc_objs(*nstr_list, str_nums);
 	if (!nstr_list) {
 		retval = -ENOMEM;
 		goto out;
-- 
2.47.3

