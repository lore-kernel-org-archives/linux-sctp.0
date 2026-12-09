Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836354;
	b=v9s31kc21TS4VhabfE7daod9DSGvZ/lD6TxE6Z0W/sABqrBpqoq7BuBa6JeHx5Y3l9L0
	 Hjm3rMRv0n7lT090NpCGaaclBuC9LOnWtV+4jAv8LYxoptk+e7wymK0EWmmv1wI2h/B1D
	 UjP6sdjv7oSus8dnS1CUmNu2YSYFODgjHXkh4CjxqBIsTZSgZkP9+tt5OJ7ZXhyfnBe00
	 aKHNRy5Sa9UvtHdTvlh8iwN5+arQVOVt6AoK3o/tJRMd2csUQ0DNqN5FaZqtGvcX6rL3L
	 2bTcL9l9IjfSzxmr8t85ebfyqYMA8ejJ4j2OHw40sfNjilE3tHsVGwq3hpWg2zAoyMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836354;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=RADX5Zy4CrEEPrqN1YenWyjR+4bHskZYroPPthPsC1c=;
	b=mFZzYMlGPAs83qU1Fx+nFzcOiEpLqx3YL/xG+YxBLyxwWEQgy7s1yIDB9wNQh55Dotco
	 TRmEX9yUUkF/Ywj6Rrbgr3BatVQerWILH8pRPf11sd3DsGwpt+OpSzrw1/EruDJJNO3lO
	 7kMjx2wZxDJzw/pnR7hOBC6/dBrXltxHBAdF/6YAObNaT+6LFXuCyqvihg3x01pEDDlXN
	 6q5MekWwDaFbTZeOMdhqZ6JRebOdhHG3kD7t9KgiYRr2IZqOgmgOvflt8zrsD1R+iWi2b
	 uDVT33g6cJgVZIi/SMZuIrssXPHesMpSLcWvq9pAIDcOM5rKPRpnIGaoJHtwpji/a/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXHK5ezv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23478606A32F;
	Wed,  9 Dec 2026 17:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXHK5ezv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E7401F0092B;
	Wed,  9 Dec 2026 17:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836353;
	bh=RADX5Zy4CrEEPrqN1YenWyjR+4bHskZYroPPthPsC1c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cXHK5ezvTqEo2wCezABOpQD6jH6sgvczSOgfmcyNd1ehclF19bNPUaIAvoLpKpl8p
	 htmrxo1M0NWE3c7m2itWnWkX/LRuZ2Bq/nV7nIy8BtA0O4FF+iViZjKw5nZZNxYNj8
	 lKT1aRRVJs5W59lVRmdtRz10lluXR4zXEtMPcKbF4PISOoWRP9/Yt5QMXpNHwPLjWs
	 i+hTJAKrYMFKL+JWX2pV/GblnVaBsH25f3INHUasuJRYtxezG1RoMTtvMqaTg7rWFg
	 YWOIiq87lKpUFTMUZFqndF4rIq6uJcLDBjpC0EgVml7A1JooSV/I11RHoM95QtFdl1
	 gMSXilIfY//jA==
Subject: Re: [PATCH net v3] net: move security_sk_clone() out of sock_copy()
From: netdev-bot+sashiko@kernel.org
To: bestswngs@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, kuniyu@google.com, willemb@google.com,
 ncardwell@google.com, matttbe@kernel.org, martineau@kernel.org,
 geliang@kernel.org, marcelo.leitner@gmail.com, lucien.xin@gmail.com,
 netdev@vger.kernel.org, mptcp@lists.linux.dev, linux-sctp@vger.kernel.org,
 bpf@vger.kernel.org, co+c4bff1ab7d214997@bugs.sh, xmei5@asu.edu
Date: Wed, 09 Dec 2026 17:12:32 +0000
Message-ID: <179683635216.3148.3502435503695202801@kernel.org>
In-Reply-To: <20261207171102.3101477-1-bestswngs@gmail.com>
References: <20261207171102.3101477-1-bestswngs@gmail.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch moves only the lsm/sk_clone_security call site.

--

net: move security_sk_clone() out of sock_copy()

This patch takes the security_sk_clone() call out of sock_copy(). The
call now happens once the new socket is initialized, in
inet_csk_clone_lock(), mptcp_sk_clone_init() and sctp_clone_sock(). The
goal is to stop a BPF LSM program from creating sk storage on a
half-initialized clone, because sk_clone() later orphans that storage.

> diff --git a/net/core/sock.c b/net/core/sock.c
> index 5ed63d2d8976f..71096e2700317 100644
> --- a/net/core/sock.c
> +++ b/net/core/sock.c
> @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const struct sock *osk)
>  
>  #ifdef CONFIG_SECURITY_NETWORK
>  	nsk->sk_security = sptr;
> -	security_sk_clone(osk, nsk);
>  #endif
>  }

[Severity: High]
This moves the sk_clone_security hook. Can the same use-after-free still
be reached through lsm/sk_alloc_security on the clone path?

sk_clone() allocates newsk without __GFP_ZERO. sk_prot_alloc() clears
the object only when init_on_alloc is enabled, and then calls into the
LSM:

net/core/sock.c:sk_prot_alloc() {
    ...
		sk = kmem_cache_alloc(slab, priority & ~__GFP_ZERO);
		if (!sk)
			return sk;
		if (want_init_on_alloc(priority))
			sk_prot_clear_nulls(sk, prot->obj_size);
    ...
		if (security_sk_alloc(sk, family, priority))
			goto out_free;
    ...
}

sk_alloc_security is not in bpf_lsm_disabled_hooks.

bpf_lsm_func_proto() returns bpf_sk_storage_get_proto for every LSM
hook.

The hook's sk argument is a plain PTR_TO_BTF_ID, and
btf_id_sock_common_types accepts that.

bpf_sk_storage_get() is guarded only by sk_fullsock() and
refcount_inc_not_zero(&sk->sk_refcnt). With init_on_alloc off, both read
leftover slab bytes at this point. The comment in bpf_sk_storage_clone()
describes this state of sk_refcnt:

	/*
	 * The maps lead to newsk as soon as an element is linked, but
	 * sk_clone() sets sk_refcnt only later.  Until then it holds whatever
	 * the slab object held before: no reference can be had yet.
	 */

If refcount_inc_not_zero() succeeds, storage is published into
newsk->sk_bpf_storage. sk_clone() then drops it:

net/core/sock.c:sk_clone() {
    ...
	newsk = sk_prot_alloc(prot, priority, sk->sk_family);
	...
	sock_copy(newsk, sk);
	...
	RCU_INIT_POINTER(newsk->sk_bpf_storage, NULL);
    ...
}

Wouldn't this leave the selem linked in the map with owner == newsk?
bpf_sk_storage_free() would see NULL when newsk is freed. Later this
chain would write to freed memory:

bpf_local_storage_map_free()->bpf_selem_unlink_nofail()->
bpf_sk_storage_uncharge()

That matches the KASAN report in the commit message.

Triggering it needs an attached lsm/sk_alloc_security program that uses
BPF_SK_STORAGE_GET_F_CREATE. After that, a remote peer completing a TCP
handshake is enough:

tcp_v4_syn_recv_sock()->tcp_create_openreq_child()->
inet_csk_clone_lock()->sk_clone_lock()->sk_clone()->sk_prot_alloc()->
security_sk_alloc()

There also seems to be a smaller variant on the sk_clone() error paths.
If sk_filter_charge() or xfrm_sk_clone_policy() fails, sk_clone() jumps
here before refcount_set(&newsk->sk_refcnt, 2) runs:

	if (unlikely(!is_charged || xfrm_sk_clone_policy(newsk, sk))) {
		...
		goto free;
	}

security_sk_free() (lsm/sk_free_security) then runs from sk_prot_free().
By then __sk_destruct() has already called bpf_sk_storage_free(), and
sk_refcnt still holds leftover bytes.

Could storage created from that hook be orphaned in the same way?

The v3 changelog says the sk_prot_alloc() initialization from v2 was
dropped. The commit message doesn't say that this path is still open.

Does the clone path need a change as well? For example, sk_refcnt and
sk_bpf_storage could be initialized before security_sk_alloc(), or sk
storage creation could be refused on sockets that are not initialized
yet.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207171102.3101477-1-bestswngs%40gmail.com
