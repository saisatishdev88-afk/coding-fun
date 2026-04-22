<div class="subpagebg" style="background-image: url('<?= base_url() ?>uploads/<?= $header_imgs[0]->privacy_policy_img ?>'); background-size: cover; background-repeat: no-repeat;">
    <div class="cust-container">
        <div class="row">
            <div class="col-md-12">
                <h3>Privacy Policy</h3>
            </div>
        </div>
    </div>
</div>
<div class="breadbg">
    <div class="cust-container">
        <div class="row">
            <div class="col-lg-12 col-md-12">
                <nav aria-label="breadcrumb position-relative">
                    <ul class="breadcrumb mb-0">
                        <li class="breadcrumb-item"><a href="#">Home</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Privacy Policy</li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
</div>
<div class="cust-container">
    <div class="pt-3 pb-3 cmscontent">
        <div class="row py-3">
            <div class="col-lg-12">
                <?= $privacy_policy[0]->description ?>
            </div>
        </div>
        <hr>
        <div class="row justify-content-center mb-3">
            <div class="col-lg-3">
                <a href="<?= base_url() ?>uploads/<?= $privacy_policy[0]->file ?>" class="btn-block btn-download" download><i class="fal fa-download"></i> Download</a>
            </div>
        </div>
    </div>
</div>


